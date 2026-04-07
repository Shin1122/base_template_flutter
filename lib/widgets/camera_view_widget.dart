// 相机取景器组件 - 支持拍照和视频录制
// 
// ## 文件说明
// 本文件提供完整的相机 UI 组件，包括：
// 1. 实时相机预览
// 2. 拍照/录像模式切换
// 3. 前后摄像头切换
// 4. 闪光灯控制
// 5. 录制时长显示
// 
// ## 使用示例
// ```dart
// CameraView(
//   onImageCaptured: (file) {
//     // 处理拍照结果
//   },
//   onVideoRecorded: (file) {
//     // 处理录像结果
//   },
// )
// ```

library;

import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../extensions/device_hardware/camera/camera_service.dart';

class CameraView extends StatefulWidget {
  final Function(File)? onImageCaptured;
  final Function(File)? onVideoRecorded;
  final Function()? onClose;
  final bool showModeSwitch;
  
  const CameraView({
    super.key,
    this.onImageCaptured,
    this.onVideoRecorded,
    this.onClose,
    this.showModeSwitch = true,
  });
  
  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> with WidgetsBindingObserver {
  final CameraService _cameraService = Get.find<CameraService>();
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeCamera();
  }
  
  Future<void> _initializeCamera() async {
    if (!_cameraService.isInitialized.value) {
      await _cameraService.initialize();
      setState(() {});
    }
  }
  
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _cameraService.isInitialized.value) {
      _initializeCamera();
    }
  }
  
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() => Stack(
        children: [
          _buildPreview(),
          _buildTopControls(),
          _buildBottomControls(),
        ],
      )),
    );
  }
  
  Widget _buildPreview() {
    if (!_cameraService.isInitialized.value || _cameraService.controller == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }
    
    final controller = _cameraService.controller!;
    
    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: controller.value.previewSize!.height,
          height: controller.value.previewSize!.width,
          child: CameraPreview(controller),
        ),
      ),
    );
  }
  
  Widget _buildTopControls() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 10,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white, size: 28),
            onPressed: widget.onClose ?? () => Get.back(),
          ),
          if (_cameraService.isRecording.value)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Obx(() => Text(
                    _cameraService.formattedDuration.value,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  )),
                ],
              ),
            ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
  
  Widget _buildBottomControls() {
    return Positioned(
      bottom: MediaQuery.of(context).padding.bottom + 20,
      left: 0,
      right: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.showModeSwitch)
            _buildModeSwitcher(),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildFlashButton(),
              _buildCaptureButton(),
              _buildSwitchCameraButton(),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildModeSwitcher() {
    return Obx(() => Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildModeItem('照片', CameraMode.photo, Icons.camera_alt),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: VerticalDivider(color: Colors.white54, thickness: 1),
          ),
          _buildModeItem('视频', CameraMode.video, Icons.videocam),
        ],
      ),
    ));
  }
  
  Widget _buildModeItem(String label, CameraMode mode, IconData icon) {
    final isSelected = _cameraService.currentMode.value == mode;
    
    return GestureDetector(
      onTap: () => _cameraService.setMode(mode),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: isSelected
            ? BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: isSelected ? Colors.black : Colors.white70),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white70,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildFlashButton() {
    return Obx(() => GestureDetector(
      onTap: () => _cameraService.toggleFlash(),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.2),
        ),
        child: Icon(
          _cameraService.isFlashOn.value ? Icons.flash_on : Icons.flash_off,
          color: Colors.white,
          size: 24,
        ),
      ),
    ));
  }
  
  Widget _buildCaptureButton() {
    return Obx(() => GestureDetector(
      onTapDown: (_) async {
        if (_cameraService.currentMode.value == CameraMode.video) {
          await _handleVideoAction();
        } else {
          await _handlePhotoAction();
        }
      },
      child: Container(
        width: 75,
        height: 75,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 4),
          color: _cameraService.isRecording.value ? Colors.red : Colors.transparent,
        ),
        child: _cameraService.isRecording.value
            ? Container(
                margin: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              )
            : null,
      ),
    ));
  }
  
  Widget _buildSwitchCameraButton() {
    return GestureDetector(
      onTap: () async {
        await _cameraService.switchCamera();
        setState(() {});
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.2),
        ),
        child: const Icon(Icons.flip_camera_ios, color: Colors.white, size: 24),
      ),
    );
  }
  
  Future<void> _handlePhotoAction() async {
    try {
      final image = await _cameraService.takePicture();
      if (image != null && widget.onImageCaptured != null) {
        widget.onImageCaptured!(image);
      }
    } catch (e) {
      Get.snackbar('错误', '拍照失败');
    }
  }
  
  Future<void> _handleVideoAction() async {
    try {
      if (!_cameraService.isRecording.value) {
        await _cameraService.startVideoRecording();
      } else {
        final video = await _cameraService.stopVideoRecording();
        if (video != null && widget.onVideoRecorded != null) {
          widget.onVideoRecorded!(video);
        }
      }
    } catch (e) {
      Get.snackbar('错误', '录像失败');
    }
  }
}
