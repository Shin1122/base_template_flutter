library;

import 'package:flutter/foundation.dart';
import '../constants/env_config.dart';

class EnvUtils {
  static String get currentEnvName {
    switch (EnvConfig.current) {
      case Environment.production:
        return 'Production';
      case Environment.staging:
        return 'Staging';
      default:
        return 'Development';
    }
  }
  
  static bool get shouldShowDebugInfo {
    return !EnvConfig.isProduction || kDebugMode;
  }
  
  static bool get shouldEnableLogging {
    return !EnvConfig.isProduction;
  }
  
  static bool get shouldEnableAnalytics {
    return EnvConfig.isProduction || EnvConfig.isStaging;
  }
  
  static bool get shouldEnableCrashlytics {
    return EnvConfig.isProduction;
  }
  
  static String get apiVersion {
    return 'v1';
  }
  
  static String get fullApiUrl {
    return '${EnvConfig.apiBaseUrl}/$apiVersion';
  }
  
  static Map<String, dynamic> get defaultHeaders {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'X-Environment': currentEnvName,
    };
  }
  
  static void printEnvInfo() {
    if (!kDebugMode) return;
    
    debugPrint('=== Environment Info ===');
    debugPrint('Environment: $currentEnvName');
    debugPrint('API Base URL: ${EnvConfig.apiBaseUrl}');
    debugPrint('Full API URL: $fullApiUrl');
    debugPrint('App Name: ${EnvConfig.appName}');
    debugPrint('Is Debug: ${EnvConfig.isDebug}');
    debugPrint('Is Release: ${EnvConfig.isRelease}');
    debugPrint('======================');
  }
}
