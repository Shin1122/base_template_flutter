library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'camera_demo_page.dart';
import 'audio_recorder_demo_page.dart';
import '../../extensions/device_hardware/camera/camera_service.dart';

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('组件演示'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection(
            '通用业务组件',
            [
              _buildDemoItem(
                '文件上传队列',
                '支持队列、断点续传、进度回调',
                Icons.cloud_upload,
                () => _showDemo('文件上传队列'),
              ),
              _buildDemoItem(
                '地区选择器',
                '中国省市区三级联动',
                Icons.location_on,
                () => _showDemo('地区选择器'),
              ),
              _buildDemoItem(
                '动态表单生成器',
                '基于JSON配置生成表单',
                Icons.assignment,
                () => _showDemo('动态表单生成器'),
              ),
              _buildDemoItem(
                '刷新加载列表',
                '下拉刷新、上拉加载更多',
                Icons.refresh,
                () => _showDemo('刷新加载列表'),
              ),
            ],
          ),
          _buildSection(
            '设备与硬件交互',
            [
              _buildDemoItem(
                '生物识别认证',
                '指纹/面容ID登录',
                Icons.fingerprint,
                () => _showDemo('生物识别认证'),
              ),
              _buildDemoItem(
                '扫码模块',
                '二维码/条码扫描',
                Icons.qr_code_scanner,
                () => _showDemo('扫码模块'),
              ),
              _buildDemoItem(
                '媒体选择器',
                '相册/相机选择、裁剪',
                Icons.photo_library,
                () => _showDemo('媒体选择器'),
              ),
              _buildDemoItem(
                '蓝牙组件',
                '蓝牙设备扫描、连接',
                Icons.bluetooth,
                () => _showDemo('蓝牙组件'),
              ),
            ],
          ),
          _buildSection(
            '运营与商业化',
            [
              _buildDemoItem(
                '埋点统计',
                '友盟/Firebase Analytics',
                Icons.analytics,
                () => _showDemo('埋点统计'),
              ),
              _buildDemoItem(
                '应用更新',
                '版本检查、强制更新',
                Icons.system_update,
                () => _showDemo('应用更新'),
              ),
              _buildDemoItem(
                '广告位',
                'Banner/插屏/激励视频',
                Icons.ad_units,
                () => _showDemo('广告位'),
              ),
            ],
          ),
          _buildSection(
            '开发工具',
            [
              _buildDemoItem(
                '调试面板',
                '日志查看、环境切换',
                Icons.developer_mode,
                () => _showDemo('调试面板'),
              ),
              _buildDemoItem(
                '环境配置',
                'DEV/STAGING/PROD',
                Icons.settings,
                () => _showDemo('环境配置'),
              ),
            ],
          ),
          _buildSection(
            '多媒体',
            [
              _buildDemoItem(
                '视频播放器',
                '网络/本地视频播放',
                Icons.video_library,
                () => _showDemo('视频播放器'),
              ),
              _buildDemoItem(
                '音频播放器',
                '音乐播放、后台播放',
                Icons.audiotrack,
                () => _showDemo('音频播放器'),
              ),
              _buildDemoItem(
                '图片浏览器',
                '单图/多图浏览、缩放',
                Icons.image,
                () => _showDemo('图片浏览器'),
              ),
            ],
          ),
          _buildSection(
            '相机与录音',
            [
              _buildDemoItem(
                '相机拍照',
                '前后摄像头切换、闪光灯',
                Icons.camera_alt,
                () => Get.to(() => const CameraDemoPage()),
              ),
              _buildDemoItem(
                '视频录制',
                '录制视频、暂停继续',
                Icons.videocam,
                () => Get.to(() => const CameraDemoPage(initialMode: CameraMode.video)),
              ),
              _buildDemoItem(
                '音频录制',
                '录音、暂停、格式选择',
                Icons.mic,
                () => Get.to(() => const AudioRecorderDemoPage()),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...children,
        const SizedBox(height: 16),
      ],
    );
  }
  
  Widget _buildDemoItem(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF6366F1).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF6366F1)),
        ),
        title: Text(title),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
  
  void _showDemo(String demoName) {
    Get.snackbar(
      '演示',
      '$demoName 功能演示',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
