// 相机服务 - 支持拍照和视频录制
// 
// ## 文件说明
// 本文件提供完整的相机功能服务，包括：
// 1. 实时预览（前后摄像头切换）
// 2. 拍照功能（高质量图片）
// 3. 视频录制（带时长控制）
// 4. 闪光灯控制
// 5. 变焦控制
// 
// ## 使用示例
// ```dart
// // 初始化相机
// final cameraService = CameraService();
// await cameraService.initialize();
// 
// // 拍照
// final image = await cameraService.takePicture();
// 
// // 开始录制视频
// await cameraService.startVideoRecording();
// 
// // 停止录制
// final video = await cameraService.stopVideoRecording();
// ```
// 
// ## 权限要求
// - Android: CAMERA, RECORD_AUDIO, WRITE_EXTERNAL_STORAGE
// - iOS: NSCameraUsageDescription, NSMicrophoneUsageDescription

library;

import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

enum CameraMode {
  photo,
  video,
}

class CameraService extends GetxService {
  static CameraService get to => Get.find<CameraService>();
  
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  
  final Rx<CameraMode> currentMode = CameraMode.photo.obs;
  final RxBool isRecording = false.obs;
  final RxBool isInitialized = false.obs;
  final RxInt currentCameraIndex = 0.obs;
  final RxBool isFlashOn = false.obs;
  final RxDouble zoomLevel = 1.0.obs;
  final RxString formattedDuration = '00:00'.obs;
  
  CameraController? get controller => _controller;
  List<CameraDescription>? get cameras => _cameras;
  
  Future<void> initialize() async {
    try {
      _cameras = await availableCameras();
      
      if (_cameras != null && _cameras!.isNotEmpty) {
        await _initController(_cameras![currentCameraIndex.value]);
        isInitialized.value = true;
      }
    } catch (e) {
      print('[CameraService] 初始化失败: $e');
      rethrow;
    }
  }
  
  Future<void> _initController(CameraDescription cameraDescription) async {
    await _controller?.dispose();
    
    _controller = CameraController(
      cameraDescription,
      ResolutionPreset.high,
      enableAudio: true,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );
    
    await _controller!.initialize();
    
    zoomLevel.value = 1.0;
  }
  
  Future<void> switchCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;
    
    final nextIndex = (currentCameraIndex.value + 1) % _cameras!.length;
    currentCameraIndex.value = nextIndex;
    
    await _initController(_cameras![nextIndex]);
  }
  
  Future<File?> takePicture() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      throw Exception('相机未初始化');
    }
    
    if (_controller!.value.isTakingPicture) {
      return null;
    }
    
    try {
      final XFile picture = await _controller!.takePicture();
      return File(picture.path);
    } catch (e) {
      print('[CameraService] 拍照失败: $e');
      return null;
    }
  }
  
  Future<void> startVideoRecording() async {
    if (_controller == null || !_controller!.value.isInitialized) {
      throw Exception('相机未初始化');
    }
    
    if (_controller!.value.isRecordingVideo) {
      return;
    }
    
    try {
      await _controller!.startVideoRecording();
      isRecording.value = true;
    } catch (e) {
      print('[CameraService] 开始录制失败: $e');
      rethrow;
    }
  }
  
  Future<File?> stopVideoRecording() async {
    if (_controller == null || !_controller!.value.isRecordingVideo) {
      return null;
    }
    
    try {
      final XFile video = await _controller!.stopVideoRecording();
      isRecording.value = false;
      return File(video.path);
    } catch (e) {
      print('[CameraService] 停止录制失败: $e');
      isRecording.value = false;
      return null;
    }
  }
  
  Future<void> toggleFlash() async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    
    try {
      if (isFlashOn.value) {
        await _controller!.setFlashMode(FlashMode.off);
        isFlashOn.value = false;
      } else {
        await _controller!.setFlashMode(FlashMode.torch);
        isFlashOn.value = true;
      }
    } catch (e) {
      print('[CameraService] 切换闪光灯失败: $e');
    }
  }
  
  Future<void> setZoom(double level) async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    
    try {
      final maxZoom = await _controller!.getMaxZoomLevel();
      final minZoom = await _controller!.getMinZoomLevel();
      final clampedZoom = level.clamp(minZoom, maxZoom);
      
      await _controller!.setZoomLevel(clampedZoom);
      zoomLevel.value = clampedZoom;
    } catch (e) {
      print('[CameraService] 设置变焦失败: $e');
    }
  }
  
  Future<void> setFocusPoint(Offset point) async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    
    try {
      await _controller!.setFocusPoint(point);
      await _controller!.setExposurePoint(point);
    } catch (e) {
      print('[CameraService] 设置焦点失败: $e');
    }
  }
  
  void setMode(CameraMode mode) {
    currentMode.value = mode;
  }
  
  Future<bool> checkPermissions() async {
    final cameraStatus = await Permission.camera.status;
    final micStatus = await Permission.microphone.status;
    
    if (!cameraStatus.isGranted) {
      final result = await Permission.camera.request();
      if (!result.isGranted) return false;
    }
    
    if (!micStatus.isGranted) {
      final result = await Permission.microphone.request();
      if (!result.isGranted) return false;
    }
    
    return true;
  }
  
  Future<void> openAppSettings() async {
    await openAppSettings();
  }
  
  @override
  void onClose() {
    _controller?.dispose();
    super.onClose();
  }
}
