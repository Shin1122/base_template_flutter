library;

import 'package:flutter/foundation.dart';
import '../constants/env_config.dart';

class DebugUtils {
  static void log(String tag, String message, [dynamic data]) {
    if (!kDebugMode) return;
    
    final timestamp = DateTime.now().toString();
    final env = EnvConfig.current.toString().split('.').last;
    
    debugPrint('[$timestamp][$env][$tag] $message');
    if (data != null) {
      debugPrint('  Data: $data');
    }
  }
  
  static void logError(String tag, String message, [dynamic error, StackTrace? stackTrace]) {
    if (!kDebugMode) return;
    
    final timestamp = DateTime.now().toString();
    
    debugPrint('[$timestamp][ERROR][$tag] $message');
    if (error != null) {
      debugPrint('  Error: $error');
    }
    if (stackTrace != null) {
      debugPrint('  StackTrace: $stackTrace');
    }
  }
  
  static void logNetwork(String method, String url, {Map<String, dynamic>? params, dynamic response}) {
    if (!kDebugMode) return;
    
    log('NETWORK', '$method $url');
    if (params != null) {
      debugPrint('  Params: $params');
    }
    if (response != null) {
      debugPrint('  Response: $response');
    }
  }
  
  static void logPerformance(String operation, Duration duration) {
    if (!kDebugMode) return;
    
    log('PERFORMANCE', '$operation took ${duration.inMilliseconds}ms');
  }
  
  static Future<T> measurePerformance<T>(String operation, Future<T> Function() task) async {
    if (!kDebugMode) {
      return await task();
    }
    
    final stopwatch = Stopwatch()..start();
    try {
      final result = await task();
      stopwatch.stop();
      logPerformance(operation, stopwatch.elapsed);
      return result;
    } catch (e) {
      stopwatch.stop();
      logPerformance(operation, stopwatch.elapsed);
      logError('PERFORMANCE', 'Operation failed: $operation', e);
      rethrow;
    }
  }
}
