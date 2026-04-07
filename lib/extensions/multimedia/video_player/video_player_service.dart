library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class VideoPlayerService extends GetxService {
  final Map<String, VideoPlayerController> _controllers = {};
  final Map<String, ChewieController> _chewieControllers = {};
  
  Future<ChewieController?> initializePlayer(
    String url, {
    String? key,
    bool autoPlay = false,
    bool looping = false,
    bool showControls = true,
    double aspectRatio = 16 / 9,
  }) async {
    final playerKey = key ?? url;
    
    if (_chewieControllers.containsKey(playerKey)) {
      return _chewieControllers[playerKey];
    }
    
    try {
      final videoController = VideoPlayerController.networkUrl(Uri.parse(url));
      await videoController.initialize();
      
      _controllers[playerKey] = videoController;
      
      final chewieController = ChewieController(
        videoPlayerController: videoController,
        autoPlay: autoPlay,
        looping: looping,
        showControls: showControls,
        aspectRatio: aspectRatio,
        placeholder: Container(
          color: Colors.black,
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Text(
              '视频加载失败: $errorMessage',
              style: const TextStyle(color: Colors.white),
            ),
          );
        },
      );
      
      _chewieControllers[playerKey] = chewieController;
      
      return chewieController;
    } catch (e) {
      print('[VideoPlayer] Error initializing player: $e');
      return null;
    }
  }
  
  Future<ChewieController?> initializeAssetPlayer(
    String assetPath, {
    String? key,
    bool autoPlay = false,
    bool looping = false,
    bool showControls = true,
    double aspectRatio = 16 / 9,
  }) async {
    final playerKey = key ?? assetPath;
    
    if (_chewieControllers.containsKey(playerKey)) {
      return _chewieControllers[playerKey];
    }
    
    try {
      final videoController = VideoPlayerController.asset(assetPath);
      await videoController.initialize();
      
      _controllers[playerKey] = videoController;
      
      final chewieController = ChewieController(
        videoPlayerController: videoController,
        autoPlay: autoPlay,
        looping: looping,
        showControls: showControls,
        aspectRatio: aspectRatio,
      );
      
      _chewieControllers[playerKey] = chewieController;
      
      return chewieController;
    } catch (e) {
      print('[VideoPlayer] Error initializing asset player: $e');
      return null;
    }
  }
  
  ChewieController? getController(String key) {
    return _chewieControllers[key];
  }
  
  void play(String key) {
    _chewieControllers[key]?.play();
  }
  
  void pause(String key) {
    _chewieControllers[key]?.pause();
  }
  
  void seekTo(String key, Duration position) {
    _chewieControllers[key]?.seekTo(position);
  }
  
  void setVolume(String key, double volume) {
    _chewieControllers[key]?.setVolume(volume);
  }
  
  void disposePlayer(String key) {
    _chewieControllers[key]?.dispose();
    _controllers[key]?.dispose();
    
    _chewieControllers.remove(key);
    _controllers.remove(key);
  }
  
  @override
  void onClose() {
    for (final controller in _chewieControllers.values) {
      controller.dispose();
    }
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    
    _chewieControllers.clear();
    _controllers.clear();
    
    super.onClose();
  }
}

class VideoPlayerWidget extends StatelessWidget {
  final ChewieController controller;
  final double? width;
  final double? height;
  
  const VideoPlayerWidget({
    super.key,
    required this.controller,
    this.width,
    this.height,
  });
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Chewie(controller: controller),
    );
  }
}
