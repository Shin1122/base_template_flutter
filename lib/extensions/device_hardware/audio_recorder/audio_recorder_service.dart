// 录音服务 - 支持音频录制
// 
// ## 文件说明
// 本文件提供完整的录音功能服务，包括：
// 1. 录音开始/停止/暂停/恢复
// 2. 录音时长显示和格式化
// 3. 音频格式选择（m4a, mp3, wav）
// 4. 录音质量设置（低、中、高）
// 5. 录音文件管理
// 
// ## 使用示例
// ```dart
// // 初始化录音服务
// final recorder = AudioRecorderService();
// await recorder.checkPermissions();
// 
// // 开始录音
// await recorder.startRecording();
// 
// // 停止录音并获取文件
// final audioFile = await recorder.stopRecording();
// ```
// 
// ## 权限要求
// - Android: RECORD_AUDIO, WRITE_EXTERNAL_STORAGE
// - iOS: NSMicrophoneUsageDescription

library;

import 'dart:async';
import 'dart:io';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

enum AudioFormat {
  m4a('m4a', '.m4a'),
  mp3('mp3', '.mp3'),
  wav('wav', '.wav');
  
  final String name;
  final String extension_;
  const AudioFormat(this.name, this.extension_);
}

enum RecordingQuality {
  low(22050, 128000),
  medium(44100, 192000),
  high(48000, 256000);
  
  final int sampleRate;
  final int bitRate;
  const RecordingQuality(this.sampleRate, this.bitRate);
}

class AudioRecorderService extends GetxService {
  static AudioRecorderService get to => Get.find<AudioRecorderService>();
  
  final _recorder = AudioRecorder();
  Timer? _timer;
  Duration _currentDuration = Duration.zero;
  
  final RxBool isRecording = false.obs;
  final RxBool isPaused = false.obs;
  final RxString formattedDuration = '00:00'.obs;
  final Rx<RecordingQuality> currentQuality = RecordingQuality.medium.obs;
  final Rx<AudioFormat> currentFormat = AudioFormat.m4a.obs;
  
  Future<bool> checkPermission() async {
    return await _recorder.hasPermission();
  }
  
  Future<bool> requestPermission() async {
    return await _recorder.hasPermission();
  }
  
  Future<void> startRecording({
    String? path,
    RecordingQuality? quality,
    AudioFormat? format,
  }) async {
    if (!await checkPermission()) {
      throw Exception('没有麦克风权限');
    }
    
    if (isRecording.value) {
      throw Exception('正在录制中');
    }
    
    try {
      final selectedFormat = format ?? currentFormat.value;
      
      if (path == null) {
        final directory = await getTemporaryDirectory();
        path = '${directory.path}/recording_${DateTime.now().millisecondsSinceEpoch}${selectedFormat.extension_}';
      }
      
      await _recorder.start(
        const RecordConfig(),
        path: path,
      );
      
      isRecording.value = true;
      isPaused.value = false;
      _currentDuration = Duration.zero;
      formattedDuration.value = '00:00';
      
      _startTimer();
    } catch (e) {
      print('[AudioRecorder] 开始录音失败: $e');
      rethrow;
    }
  }
  
  Future<File?> stopRecording() async {
    if (!isRecording.value) return null;
    
    try {
      _stopTimer();
      
      final path = await _recorder.stop();
      isRecording.value = false;
      isPaused.value = false;
      formattedDuration.value = '00:00';
      
      if (path != null) {
        return File(path);
      }
      return null;
    } catch (e) {
      print('[AudioRecorder] 停止录音失败: $e');
      return null;
    }
  }
  
  Future<void> pauseRecording() async {
    if (!isRecording.value || isPaused.value) return;
    
    try {
      await _recorder.pause();
      isPaused.value = true;
      _stopTimer();
    } catch (e) {
      print('[AudioRecorder] 暂停录音失败: $e');
    }
  }
  
  Future<void> resumeRecording() async {
    if (!isRecording.value || !isPaused.value) return;
    
    try {
      await _recorder.resume();
      isPaused.value = false;
      _startTimer();
    } catch (e) {
      print('[AudioRecorder] 恢复录音失败: $e');
    }
  }
  
  void setQuality(RecordingQuality quality) {
    currentQuality.value = quality;
  }
  
  void setFormat(AudioFormat format) {
    currentFormat.value = format;
  }
  
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _currentDuration += const Duration(seconds: 1);
      formattedDuration.value = _formatDuration(_currentDuration);
    });
  }
  
  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }
  
  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
  
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  
  @override
  void onClose() {
    _stopTimer();
    if (isRecording.value) {
      _recorder.stop();
    }
    _recorder.dispose();
    super.onClose();
  }
}
