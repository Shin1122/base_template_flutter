library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

class AudioPlayerService extends GetxService {
  final AudioPlayer _player = AudioPlayer();
  final Rx<Duration> position = Duration.zero.obs;
  final Rx<Duration> duration = Duration.zero.obs;
  final Rx<PlayerState?> playerState = Rx<PlayerState?>(null);
  final RxDouble volume = 1.0.obs;
  final RxDouble speed = 1.0.obs;
  
  AudioPlayer get player => _player;
  
  @override
  Future<void> onInit() async {
    super.onInit();
    
    _player.positionStream.listen((pos) {
      position.value = pos;
    });
    
    _player.durationStream.listen((dur) {
      if (dur != null) {
        duration.value = dur;
      }
    });
    
    _player.playerStateStream.listen((state) {
      playerState.value = state;
    });
  }
  
  Future<void> setUrl(String url) async {
    try {
      await _player.setUrl(url);
    } catch (e) {
      print('[AudioPlayer] Error setting URL: $e');
    }
  }
  
  Future<void> setAsset(String assetPath) async {
    try {
      await _player.setAsset(assetPath);
    } catch (e) {
      print('[AudioPlayer] Error setting asset: $e');
    }
  }
  
  Future<void> setFilePath(String filePath) async {
    try {
      await _player.setFilePath(filePath);
    } catch (e) {
      print('[AudioPlayer] Error setting file: $e');
    }
  }
  
  Future<void> play() async {
    await _player.play();
  }
  
  Future<void> pause() async {
    await _player.pause();
  }
  
  Future<void> stop() async {
    await _player.stop();
  }
  
  Future<void> seek(Duration position) async {
    await _player.seek(position);
  }
  
  Future<void> setVolume(double vol) async {
    await _player.setVolume(vol);
    volume.value = vol;
  }
  
  Future<void> setSpeed(double spd) async {
    await _player.setSpeed(spd);
    speed.value = spd;
  }
  
  Future<void> setLoopMode(LoopMode mode) async {
    await _player.setLoopMode(mode);
  }
  
  bool get isPlaying => _player.playing;
  bool get isPaused => playerState.value?.processingState == ProcessingState.ready;
  bool get isStopped => playerState.value?.processingState == ProcessingState.idle;
  
  @override
  void onClose() {
    _player.dispose();
    super.onClose();
  }
}

class AudioPlayerWidget extends StatelessWidget {
  final AudioPlayerService service;
  final Color? color;
  final bool showProgress;
  final bool showControls;
  
  const AudioPlayerWidget({
    super.key,
    required this.service,
    this.color,
    this.showProgress = true,
    this.showControls = true,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color ?? Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showProgress)
            Obx(() {
              return Column(
                children: [
                  Slider(
                    value: service.position.value.inSeconds.toDouble(),
                    max: service.duration.value.inSeconds.toDouble(),
                    onChanged: (value) {
                      service.seek(Duration(seconds: value.toInt()));
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_formatDuration(service.position.value)),
                      Text(_formatDuration(service.duration.value)),
                    ],
                  ),
                ],
              );
            }),
          if (showControls)
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.replay_10),
                    onPressed: () {
                      final newPosition = service.position.value - const Duration(seconds: 10);
                      service.seek(newPosition.isNegative ? Duration.zero : newPosition);
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      service.isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 48,
                    ),
                    onPressed: () {
                      if (service.isPlaying) {
                        service.pause();
                      } else {
                        service.play();
                      }
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.forward_10),
                    onPressed: () {
                      final newPosition = service.position.value + const Duration(seconds: 10);
                      service.seek(newPosition > service.duration.value ? service.duration.value : newPosition);
                    },
                  ),
                ],
              );
            }),
        ],
      ),
    );
  }
  
  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
