// 录音组件 - 支持音频录制和波形显示
// 
// ## 文件说明
// 本文件提供完整的录音 UI 组件，包括：
// 1. 录音按钮（开始/停止/暂停/恢复）
// 2. 录音时长显示
// 3. 音频波形可视化
// 4. 录音质量选择
// 5. 音频格式选择
// 
// ## 使用示例
// ```dart
// AudioRecorderView(
//   onRecordingComplete: (file) {
//     // 处理录音结果
//   },
// )
// ```

library;

import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../extensions/device_hardware/audio_recorder/audio_recorder_service.dart';

class AudioRecorderView extends StatelessWidget {
  final Function(File)? onRecordingComplete;
  final bool showQualitySelector;
  final bool showFormatSelector;
  
  const AudioRecorderView({
    super.key,
    this.onRecordingComplete,
    this.showQualitySelector = false,
    this.showFormatSelector = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildWaveform(),
          const SizedBox(height: 24),
          _buildDurationDisplay(),
          const SizedBox(height: 24),
          if (showQualitySelector) ...[
            _buildQualitySelector(context),
            const SizedBox(height: 16),
          ],
          if (showFormatSelector) ...[
            _buildFormatSelector(context),
            const SizedBox(height: 16),
          ],
          _buildControlButtons(),
        ],
      ),
    );
  }
  
  Widget _buildWaveform() {
    return Obx(() => Container(
      height: 100,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: AudioRecorderService.to.isRecording.value
          ? _buildActiveWaveform()
          : _buildIdleWaveform(),
    ));
  }
  
  Widget _buildActiveWaveform() {
    return Obx(() => CustomPaint(
      size: Size.infinite,
      painter: WaveformPainter(
        amplitude: 50.0,
        isRecording: true,
      ),
    ));
  }
  
  Widget _buildIdleWaveform() {
    return Center(
      child: Icon(
        Icons.mic_none,
        size: 48,
        color: Colors.grey[400],
      ),
    );
  }
  
  Widget _buildDurationDisplay() {
    return Obx(() => Text(
      AudioRecorderService.to.formattedDuration.value,
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: AudioRecorderService.to.isRecording.value ? Colors.red : Colors.black87,
      ),
    ));
  }
  
  Widget _buildControlButtons() {
    return Obx(() => Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (!AudioRecorderService.to.isRecording.value)
          _buildStartButton()
        else if (AudioRecorderService.to.isPaused.value)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildResumeButton(),
              const SizedBox(width: 16),
              _buildStopButton(),
            ],
          )
        else
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPauseButton(),
              const SizedBox(width: 16),
              _buildStopButton(),
            ],
          ),
      ],
    ));
  }
  
  Widget _buildStartButton() {
    return GestureDetector(
      onTapDown: (_) => _startRecording(),
      onTapUp: (_) => _stopRecording(),
      onTapCancel: () => _stopRecording(),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.red[400]!, Colors.red[600]!],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.mic, color: Colors.white, size: 36),
      ),
    );
  }
  
  Widget _buildPauseButton() {
    return GestureDetector(
      onTap: () => _pauseRecording(),
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.orange[100],
          border: Border.all(color: Colors.orange[300]!, width: 2),
        ),
        child: Icon(Icons.pause, color: Colors.orange[700], size: 28),
      ),
    );
  }
  
  Widget _buildResumeButton() {
    return GestureDetector(
      onTap: () => _resumeRecording(),
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.green[100],
          border: Border.all(color: Colors.green[300]!, width: 2),
        ),
        child: Icon(Icons.play_arrow, color: Colors.green[700], size: 28),
      ),
    );
  }
  
  Widget _buildStopButton() {
    return GestureDetector(
      onTap: () => _stopRecording(),
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.red[50],
          border: Border.all(color: Colors.red[200]!, width: 2),
        ),
        child: Icon(Icons.stop, color: Colors.red[400], size: 28),
      ),
    );
  }
  
  Widget _buildQualitySelector(BuildContext context) {
    return Obx(() => Wrap(
      spacing: 8,
      runSpacing: 8,
      children: RecordingQuality.values.map((quality) {
        final isSelected = AudioRecorderService.to.currentQuality.value == quality;
        return ChoiceChip(
          label: Text(_getQualityLabel(quality)),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) AudioRecorderService.to.setQuality(quality);
          },
          selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
        );
      }).toList(),
    ));
  }
  
  Widget _buildFormatSelector(BuildContext context) {
    return Obx(() => Wrap(
      spacing: 8,
      runSpacing: 8,
      children: AudioFormat.values.map((format) {
        final isSelected = AudioRecorderService.to.currentFormat.value == format;
        return ChoiceChip(
          label: Text(format.name.toUpperCase()),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) AudioRecorderService.to.setFormat(format);
          },
          selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
        );
      }).toList(),
    ));
  }
  
  String _getQualityLabel(RecordingQuality quality) {
    switch (quality) {
      case RecordingQuality.low:
        return '低质量';
      case RecordingQuality.medium:
        return '中等质量';
      case RecordingQuality.high:
        return '高质量';
    }
  }
  
  Future<void> _startRecording() async {
    try {
      await AudioRecorderService.to.startRecording();
    } catch (e) {
      Get.snackbar('错误', e.toString());
    }
  }
  
  Future<void> _stopRecording() async {
    try {
      final file = await AudioRecorderService.to.stopRecording();
      if (file != null && onRecordingComplete != null) {
        onRecordingComplete!(file);
      }
    } catch (e) {
      Get.snackbar('错误', '录音失败');
    }
  }
  
  Future<void> _pauseRecording() async {
    try {
      await AudioRecorderService.to.pauseRecording();
    } catch (e) {
      Get.snackbar('错误', '暂停失败');
    }
  }
  
  Future<void> _resumeRecording() async {
    try {
      await AudioRecorderService.to.resumeRecording();
    } catch (e) {
      Get.snackbar('错误', '恢复失败');
    }
  }
}

class WaveformPainter extends CustomPainter {
  final double amplitude;
  final bool isRecording;
  
  WaveformPainter({required this.amplitude, required this.isRecording});
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isRecording ? Colors.red : Colors.grey
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    
    final centerY = size.height / 2;
    final waveHeight = (amplitude / 100) * (size.height / 2 - 10);
    
    final path = Path();
    path.moveTo(0, centerY);
    
    for (double x = 0; x < size.width; x += 5) {
      final y = centerY + (math.sin(x / 20) * waveHeight);
      path.lineTo(x, y);
    }
    
    canvas.drawPath(path, paint);
  }
  
  @override
  bool shouldRepaint(covariant WaveformPainter oldDelegate) {
    return oldDelegate.amplitude != amplitude || oldDelegate.isRecording != isRecording;
  }
}
