library;

import 'package:get/get.dart';

abstract class AnalyticsProvider {
  Future<void> init();
  Future<void> trackEvent(String eventName, {Map<String, dynamic>? properties});
  Future<void> trackPageView(String pageName);
  Future<void> setUserId(String userId);
  Future<void> setUserProperty(String key, dynamic value);
  Future<void> trackError(dynamic error, StackTrace? stackTrace);
}

class UmengAnalyticsProvider implements AnalyticsProvider {
  @override
  Future<void> init() async {
    print('[Analytics] Umeng initialized');
  }
  
  @override
  Future<void> trackEvent(String eventName, {Map<String, dynamic>? properties}) async {
    print('[Analytics] Event: $eventName, Properties: $properties');
  }
  
  @override
  Future<void> trackPageView(String pageName) async {
    print('[Analytics] PageView: $pageName');
  }
  
  @override
  Future<void> setUserId(String userId) async {
    print('[Analytics] UserId: $userId');
  }
  
  @override
  Future<void> setUserProperty(String key, dynamic value) async {
    print('[Analytics] UserProperty: $key = $value');
  }
  
  @override
  Future<void> trackError(dynamic error, StackTrace? stackTrace) async {
    print('[Analytics] Error: $error');
  }
}

class FirebaseAnalyticsProvider implements AnalyticsProvider {
  @override
  Future<void> init() async {
    print('[Analytics] Firebase initialized');
  }
  
  @override
  Future<void> trackEvent(String eventName, {Map<String, dynamic>? properties}) async {
    print('[Analytics] Event: $eventName, Properties: $properties');
  }
  
  @override
  Future<void> trackPageView(String pageName) async {
    print('[Analytics] PageView: $pageName');
  }
  
  @override
  Future<void> setUserId(String userId) async {
    print('[Analytics] UserId: $userId');
  }
  
  @override
  Future<void> setUserProperty(String key, dynamic value) async {
    print('[Analytics] UserProperty: $key = $value');
  }
  
  @override
  Future<void> trackError(dynamic error, StackTrace? stackTrace) async {
    print('[Analytics] Error: $error');
  }
}

class AnalyticsService extends GetxService {
  final List<AnalyticsProvider> _providers = [];
  
  Future<void> addProvider(AnalyticsProvider provider) async {
    await provider.init();
    _providers.add(provider);
  }
  
  Future<void> trackEvent(String eventName, {Map<String, dynamic>? properties}) async {
    for (final provider in _providers) {
      await provider.trackEvent(eventName, properties: properties);
    }
  }
  
  Future<void> trackPageView(String pageName) async {
    for (final provider in _providers) {
      await provider.trackPageView(pageName);
    }
  }
  
  Future<void> setUserId(String userId) async {
    for (final provider in _providers) {
      await provider.setUserId(userId);
    }
  }
  
  Future<void> setUserProperty(String key, dynamic value) async {
    for (final provider in _providers) {
      await provider.setUserProperty(key, value);
    }
  }
  
  Future<void> trackError(dynamic error, StackTrace? stackTrace) async {
    for (final provider in _providers) {
      await provider.trackError(error, stackTrace);
    }
  }
}
