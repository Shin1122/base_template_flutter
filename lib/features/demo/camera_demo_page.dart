// 相机功能演示页面
// 
// ## 文件说明
// 本文件提供相机和视频录制的完整演示，包括：
// 1. 拍照功能演示
// 2. 视频录制功能演示
// 3. 前后摄像头切换
// 4. 闪光灯控制
// 5. 录制结果展示

library;

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../extensions/device_hardware/camera/camera_service.dart';
import '../../widgets/camera_view_widget.dart';

class CameraDemoPage extends StatefulWidget {
  final CameraMode initialMode;
  
  const CameraDemoPage({
    super.key,
    this.initialMode = CameraMode.photo,
  });
  
  @override
  State<CameraDemoPage> createState() => _CameraDemoPageState();
}

class _CameraDemoPageState extends State<CameraDemoPage> {
  File? _capturedMedia;
  bool _isVideo = false;
  
  @override
  void initState() {
    super.initState();
    _isVideo = widget.initialMode == CameraMode.video;
    _initCamera();
  }
  
  Future<void> _initCamera() async {
    try {
      if (!CameraService.to.isInitialized.value) {
        await CameraService.to.initialize();
        setState(() {});
      }
      
      if (_isVideo) {
        CameraService.to.currentMode.value = CameraMode.video;
      }
    } catch (e) {
      Get.snackbar('错误', '相机初始化失败: $e');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: Text(
          _isVideo ? '视频录制' : '拍照',
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          Obx(() => PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onSelected: (value) {
              switch (value) {
                case 'switch_camera':
                  _switchCamera();
                  break;
                case 'toggle_flash':
                  _toggleFlash();
                  break;
                case 'toggle_mode':
                  _toggleMode();
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'switch_camera',
                child: Row(
                  children: [
                    const Icon(Icons.flip_camera_ios),
                    const SizedBox(width: 8),
                    Text(CameraService.to.currentCameraIndex.value == 0 
                        ? '切换到前置摄像头' 
                        : '切换到后置摄像头'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'toggle_flash',
                child: Row(
                  children: [
                    Icon(CameraService.to.isFlashOn.value 
                        ? Icons.flash_off 
                        : Icons.flash_on),
                    const SizedBox(width: 8),
                    Text(CameraService.to.isFlashOn.value 
                        ? '关闭闪光灯' 
                        : '开启闪光灯'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'toggle_mode',
                child: Row(
                  children: [
                    Icon(_isVideo ? Icons.camera_alt : Icons.videocam),
                    const SizedBox(width: 8),
                    Text(_isVideo ? '切换到拍照模式' : '切换到录像模式'),
                  ],
                ),
              ),
            ],
          )),
        ],
      ),
      body: _capturedMedia != null 
          ? _buildPreviewScreen()
          : CameraView(
              onImageCaptured: (file) {
                setState(() {
                  _capturedMedia = file;
                  _isVideo = false;
                });
              },
              onVideoRecorded: (file) {
                setState(() {
                  _capturedMedia = file;
                  _isVideo = true;
                });
              },
            ),
    );
  }
  
  Widget _buildPreviewScreen() {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: _isVideo
              ? Image.file(_capturedMedia!, fit: BoxFit.cover)
              : Image.file(_capturedMedia!, fit: BoxFit.cover),
        ),
        Positioned(
          top: MediaQuery.of(context).padding.top + 60,
          left: 16,
          right: 16,
          child: Card(
            color: Colors.black54,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isVideo ? Icons.videocam : Icons.camera_alt,
                    color: Colors.white,
                    size: 32,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isVideo ? '视频录制完成' : '照片拍摄完成',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '文件路径: ${_capturedMedia!.path}',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '文件大小: ${(_capturedMedia!.lengthSync() / 1024).toStringAsFixed(1)} KB',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: MediaQuery.of(context).padding.bottom + 40,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () => setState(() => _capturedMedia = null),
                icon: const Icon(Icons.replay),
                label: const Text('重新拍摄'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white24,
                  foregroundColor: Colors.white,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  Get.snackbar('成功', '已保存到相册');
                },
                icon: const Icon(Icons.save),
                label: const Text('保存'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  Future<void> _switchCamera() async {
    try {
      await CameraService.to.switchCamera();
    } catch (e) {
      Get.snackbar('错误', '切换摄像头失败');
    }
  }
  
  Future<void> _toggleFlash() async {
    try {
      await CameraService.to.toggleFlash();
    } catch (e) {
      Get.snackbar('错误', '切换闪光灯失败');
    }
  }
  
  void _toggleMode() {
    setState(() {
      _isVideo = !_isVideo;
      CameraService.to.currentMode.value = _isVideo 
          ? CameraMode.video 
          : CameraMode.photo;
    });
  }
}
