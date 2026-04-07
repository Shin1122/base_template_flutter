library;

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class AppLifecycleService extends GetxService {
  static AppLifecycleService get to => Get.find();
  
  final Rx<AppLifecycleState> lifecycleState = AppLifecycleState.resumed.obs;
  final RxBool isInBackground = false.obs;
  final RxBool isResumed = true.obs;
  final RxBool isPaused = false.obs;
  final RxBool isDetached = false.obs;
  
  DateTime? _pausedTime;
  Duration? _backgroundDuration;
  
  static AppLifecycleService? _instance;
  
  AppLifecycleService._() {
    _instance = this;
  }
  
  factory AppLifecycleService() {
    return _instance ?? AppLifecycleService._();
  }
  
  void updateLifecycleState(AppLifecycleState state) {
    final previousState = lifecycleState.value;
    lifecycleState.value = state;
    
    switch (state) {
      case AppLifecycleState.resumed:
        isResumed.value = true;
        isInBackground.value = false;
        isPaused.value = false;
        isDetached.value = false;
        
        if (_pausedTime != null) {
          _backgroundDuration = DateTime.now().difference(_pausedTime!);
          _pausedTime = null;
        }
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.paused:
        isPaused.value = true;
        isInBackground.value = true;
        isResumed.value = false;
        _pausedTime = DateTime.now();
        break;
      case AppLifecycleState.detached:
        isDetached.value = true;
        break;
      case AppLifecycleState.hidden:
        break;
    }
    
    onStateChanged?.call(state, previousState);
  }
  
  void Function(AppLifecycleState current, AppLifecycleState previous)? onStateChanged;
  
  Duration? get backgroundDuration => _backgroundDuration;
  
  bool get justResumedFromBackground {
    return isResumed.value && 
           _backgroundDuration != null && 
           (_backgroundDuration!.inSeconds > 0);
  }
  
  void clearBackgroundDuration() {
    _backgroundDuration = null;
  }
}
