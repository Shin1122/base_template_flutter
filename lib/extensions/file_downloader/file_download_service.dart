library;

import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

enum DownloadStatus { idle, downloading, paused, completed, failed, cancelled }

class DownloadTask {
  String id;
  String url;
  String savePath;
  DownloadStatus status;
  double progress;
  int receivedBytes;
  int totalBytes;
  CancelToken cancelToken;
  String? errorMessage;
  
  DownloadTask({
    required this.id,
    required this.url,
    required this.savePath,
    this.status = DownloadStatus.idle,
    this.progress = 0.0,
    this.receivedBytes = 0,
    this.totalBytes = 0,
    CancelToken? cancelToken,
    this.errorMessage,
  }) : cancelToken = cancelToken ?? CancelToken();
}

class FileDownloadService extends GetxService {
  static FileDownloadService get to => Get.find();
  
  final Dio _dio = Dio();
  final RxMap<String, DownloadTask> tasks = <String, DownloadTask>{}.obs;
  final RxInt activeDownloads = 0.obs;
  final RxInt maxConcurrentDownloads = 3.obs;
  
  @override
  void onInit() {
    super.onInit();
  }
  
  @override
  void onClose() {
    _cancelAllTasks();
    super.onClose();
  }
  
  Future<DownloadTask?> download({
    required String url,
    String? fileName,
    String? saveDir,
    void Function(int received, int total)? onProgress,
    void Function()? onComplete,
    void Function(dynamic error)? onError,
    Map<String, dynamic>? headers,
    CancelToken? cancelToken,
  }) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final directory = saveDir ?? (await getApplicationDocumentsDirectory()).path;
    final name = fileName ?? url.split('/').last;
    final savePath = '$directory/$name';
    
    final task = DownloadTask(
      id: id,
      url: url,
      savePath: savePath,
      status: DownloadStatus.downloading,
      cancelToken: cancelToken ?? CancelToken(),
    );
    
    tasks[id] = task;
    activeDownloads.value++;
    
    try {
      await _dio.download(
        url,
        savePath,
        cancelToken: task.cancelToken,
        options: Options(headers: headers),
        onReceiveProgress: (received, total) {
          if (total <= 0) return;
          
          task.receivedBytes = received;
          task.totalBytes = total;
          task.progress = received / total;
          
          tasks.refresh();
          onProgress?.call(received, total);
        },
      );
      
      task.status = DownloadStatus.completed;
      tasks.refresh();
      activeDownloads.value--;
      
      onComplete?.call();
      return task;
    } catch (e) {
      if (e is DioException && e.type == DioExceptionType.cancel) {
        task.status = DownloadStatus.cancelled;
      } else {
        task.status = DownloadStatus.failed;
        task.errorMessage = e.toString();
      }
      
      tasks.refresh();
      activeDownloads.value--;
      
      onError?.call(e);
      return null;
    }
  }
  
  Future<void> pauseDownload(String taskId) async {
    final task = tasks[taskId];
    if (task != null && task.status == DownloadStatus.downloading) {
      task.cancelToken.cancel('用户暂停');
      task.status = DownloadStatus.paused;
      tasks.refresh();
      activeDownloads.value--;
    }
  }
  
  Future<void> resumeDownload(String taskId) async {
    final task = tasks[taskId];
    if (task != null && task.status == DownloadStatus.paused) {
      download(
        url: task.url,
        fileName: task.savePath.split('/').last,
      );
    }
  }
  
  Future<void> cancelDownload(String taskId) async {
    final task = tasks[taskId];
    if (task != null && (task.status == DownloadStatus.downloading || task.status == DownloadStatus.paused)) {
      task.cancelToken.cancel('用户取消');
      task.status = DownloadStatus.cancelled;
      tasks.refresh();
      
      final file = File(task.savePath);
      if (await file.exists()) {
        await file.delete();
      }
    }
  }
  
  void _cancelAllTasks() {
    for (final task in tasks.values) {
      if (task.status == DownloadStatus.downloading || task.status == DownloadStatus.paused) {
        task.cancelToken.cancel('取消所有任务');
      }
    }
    tasks.clear();
    activeDownloads.value = 0;
  }
  
  Future<void> removeCompletedTasks() async {
    final keysToRemove = <String>[];
    
    for (final entry in tasks.entries) {
      if (entry.value.status == DownloadStatus.completed ||
          entry.value.status == DownloadStatus.failed ||
          entry.value.status == DownloadStatus.cancelled) {
        keysToRemove.add(entry.key);
      }
    }
    
    for (final key in keysToRemove) {
      tasks.remove(key);
    }
  }
  
  Future<void> deleteTask(String taskId) async {
    final task = tasks[taskId];
    if (task != null) {
      if (task.status == DownloadStatus.downloading || task.status == DownloadStatus.paused) {
        task.cancelToken.cancel();
      }
      
      final file = File(task.savePath);
      if (await file.exists()) {
        await file.delete();
      }
      
      tasks.remove(taskId);
    }
  }
}
