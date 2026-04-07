library;

import 'package:get/get.dart';

abstract class BaseService extends GetxService {
  bool _isInitialized = false;
  
  bool get isInitialized => _isInitialized;
  
  Future<void> onInit() async {
    super.onInit();
    _isInitialized = true;
  }
  
  Future<void> onDispose() async {
    _isInitialized = false;
  }
  
  void log(String message) {
    print('[$runtimeType] $message');
  }
  
  void logError(String message, [dynamic error]) {
    print('[$runtimeType] ERROR: $message');
    if (error != null) {
      print('[$runtimeType] Error details: $error');
    }
  }
}
