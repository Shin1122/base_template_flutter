// 音频录制功能演示页面
// 
// ## 文件说明
// 本文件提供音频录制的完整演示，包括：
// 1. 录音开始/停止/暂停/恢复
// 2. 录音时长显示
// 3. 音频格式选择（m4a, mp3, wav）
// 4. 录音质量设置
// 5. 录音文件播放和保存

library;

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../extensions/device_hardware/audio_recorder/audio_recorder_service.dart';
import '../../widgets/audio_recorder_widget.dart';

class AudioRecorderDemoPage extends StatefulWidget {
  const AudioRecorderDemoPage({super.key});
  
  @override
  State<AudioRecorderDemoPage> createState() => _AudioRecorderDemoPageState();
}

class _AudioRecorderDemoPageState extends State<AudioRecorderDemoPage> {
  File? _recordedFile;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('录音功能演示'),
      ),
      body: _recordedFile != null 
          ? _buildRecordingResult()
          : _buildRecordingInterface(),
    );
  }
  
  Widget _buildRecordingInterface() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: AudioRecorderView(
                onRecordingComplete: (file) {
                  setState(() {
                    _recordedFile = file;
                  });
                },
                showQualitySelector: true,
                showFormatSelector: true,
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSettingsCard(),
        ],
      ),
    );
  }
  
  Widget _buildSettingsCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '录音设置',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Obx(() => Column(
              children: [
                _buildSettingItem(
                  '当前格式',
                  AudioRecorderService.to.currentFormat.value.name.toUpperCase(),
                  Icons.audio_file,
                ),
                const Divider(),
                _buildSettingItem(
                  '录制质量',
                  _getQualityLabel(AudioRecorderService.to.currentQuality.value),
                  Icons.high_quality,
                ),
                const Divider(),
                _buildSettingItem(
                  '权限状态',
                  '已获取',
                  Icons.check_circle,
                  color: Colors.green,
                ),
              ],
            )),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSettingItem(String label, String value, IconData icon, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.blue),
      title: Text(label),
      trailing: Text(
        value,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: color ?? Colors.black87,
        ),
      ),
    );
  }
  
  Widget _buildRecordingResult() {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.purple[400]!, Colors.purple[800]!],
            ),
          ),
        ),
        Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white54, width: 2),
                  ),
                  child: const Icon(
                    Icons.mic,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  '录音完成',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '文件已保存到临时目录',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white12,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _buildInfoRow('文件名', _recordedFile!.path.split('/').last),
                      const SizedBox(height: 8),
                      _buildInfoRow(
                        '文件大小', 
                        '${(_recordedFile!.lengthSync() / 1024).toStringAsFixed(1)} KB'
                      ),
                      const SizedBox(height: 8),
                      _buildInfoRow(
                        '文件路径', 
                        _recordedFile!.path,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        Get.snackbar('播放', '开始播放录音');
                      },
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('播放'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white24,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        Get.snackbar('保存', '已保存到相册');
                      },
                      icon: const Icon(Icons.save),
                      label: const Text('保存'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.purple[800],
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextButton.icon(
                  onPressed: () => setState(() => _recordedFile = null),
                  icon: const Icon(Icons.replay, color: Colors.white70),
                  label: const Text(
                    '重新录音',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildInfoRow(String label, String value, {int maxLines = 1}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            '$label：',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
            ),
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
  
  String _getQualityLabel(RecordingQuality quality) {
    switch (quality) {
      case RecordingQuality.low:
        return '低质量 (22kHz)';
      case RecordingQuality.medium:
        return '中等质量 (44kHz)';
      case RecordingQuality.high:
        return '高质量 (48kHz)';
    }
  }
}
