library;

import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

class UploadTask {
  final String id;
  final File file;
  final String url;
  final String? fileName;
  final Map<String, dynamic>? extraData;
  final void Function(double progress)? onProgress;
  final void Function(String url)? onSuccess;
  final void Function(String error)? onError;
  
  UploadTask({
    required this.id,
    required this.file,
    required this.url,
    this.fileName,
    this.extraData,
    this.onProgress,
    this.onSuccess,
    this.onError,
  });
}

class UploadQueueService extends GetxService {
  final List<UploadTask> _queue = [];
  final Map<String, dio.CancelToken> _cancelTokens = {};
  bool _isProcessing = false;
  int _maxConcurrent = 3;
  int _currentCount = 0;
  
  List<UploadTask> get queue => List.unmodifiable(_queue);
  bool get isProcessing => _isProcessing;
  int get queueLength => _queue.length;
  
  Future<void> addTask(UploadTask task) async {
    _queue.add(task);
    print('[UploadQueue] Task added: ${task.id}');
    
    if (!_isProcessing) {
      _processQueue();
    }
  }
  
  Future<void> addTasks(List<UploadTask> tasks) async {
    _queue.addAll(tasks);
    print('[UploadQueue] ${tasks.length} tasks added');
    
    if (!_isProcessing) {
      _processQueue();
    }
  }
  
  void cancelTask(String taskId) {
    final cancelToken = _cancelTokens[taskId];
    if (cancelToken != null) {
      cancelToken.cancel('User cancelled');
      _cancelTokens.remove(taskId);
    }
    
    _queue.removeWhere((task) => task.id == taskId);
    print('[UploadQueue] Task cancelled: $taskId');
  }
  
  void cancelAll() {
    for (final token in _cancelTokens.values) {
      token.cancel('User cancelled all');
    }
    _cancelTokens.clear();
    _queue.clear();
    print('[UploadQueue] All tasks cancelled');
  }
  
  Future<void> _processQueue() async {
    if (_isProcessing) return;
    _isProcessing = true;
    
    while (_queue.isNotEmpty && _currentCount < _maxConcurrent) {
      final task = _queue.first;
      _currentCount++;
      
      _processTask(task).whenComplete(() {
        _currentCount--;
        _queue.remove(task);
        
        if (_queue.isNotEmpty && _currentCount < _maxConcurrent) {
          _processQueue();
        } else if (_queue.isEmpty && _currentCount == 0) {
          _isProcessing = false;
        }
      });
    }
    
    if (_queue.isEmpty) {
      _isProcessing = false;
    }
  }
  
  Future<void> _processTask(UploadTask task) async {
    final cancelToken = dio.CancelToken();
    _cancelTokens[task.id] = cancelToken;
    
    try {
      final httpClient = dio.Dio();
      final fileName = task.fileName ?? task.file.path.split('/').last;
      
      final formData = dio.FormData.fromMap({
        'file': await dio.MultipartFile.fromFile(
          task.file.path,
          filename: fileName,
        ),
        ...?task.extraData,
      });
      
      final response = await httpClient.post(
        task.url,
        data: formData,
        cancelToken: cancelToken,
        onSendProgress: (sent, total) {
          if (total > 0 && task.onProgress != null) {
            final progress = sent / total;
            task.onProgress!(progress);
          }
        },
      );
      
      if (response.statusCode == 200) {
        final url = response.data['url'] ?? '';
        task.onSuccess?.call(url);
        print('[UploadQueue] Task completed: ${task.id}');
      } else {
        throw Exception('Upload failed with status: ${response.statusCode}');
      }
    } catch (e) {
      if (e is dio.DioException && e.type == dio.DioExceptionType.cancel) {
        print('[UploadQueue] Task cancelled: ${task.id}');
      } else {
        task.onError?.call(e.toString());
        print('[UploadQueue] Task failed: ${task.id}, Error: $e');
      }
    } finally {
      _cancelTokens.remove(task.id);
    }
  }
  
  @override
  void onClose() {
    cancelAll();
    super.onClose();
  }
}
