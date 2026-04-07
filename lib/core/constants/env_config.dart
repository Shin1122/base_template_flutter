library;

import 'package:flutter/foundation.dart';

enum Environment {
  development,
  staging,
  production,
}

class EnvConfig {
  static Environment get current {
    const String env = String.fromEnvironment('ENV', defaultValue: 'dev');
    switch (env) {
      case 'prod':
        return Environment.production;
      case 'staging':
        return Environment.staging;
      default:
        return Environment.development;
    }
  }

  static bool get isDevelopment => current == Environment.development;
  static bool get isStaging => current == Environment.staging;
  static bool get isProduction => current == Environment.production;
  static bool get isDebug => kDebugMode;
  static bool get isRelease => kReleaseMode;

  static String get apiBaseUrl {
    switch (current) {
      case Environment.production:
        return 'https://api.production.com';
      case Environment.staging:
        return 'https://api.staging.com';
      default:
        return 'https://api.dev.com';
    }
  }

  static String get appName {
    switch (current) {
      case Environment.production:
        return 'App';
      case Environment.staging:
        return 'App Staging';
      default:
        return 'App Dev';
    }
  }
}
