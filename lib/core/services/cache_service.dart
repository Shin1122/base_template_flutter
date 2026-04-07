library;

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class CacheService extends GetxService {
  final GetStorage _storage = GetStorage();
  final String _cachePrefix = 'cache_';
  
  static CacheService get to => Get.find();
  
  Future<void> set(
    String key,
    dynamic value, {
    Duration? duration,
  }) async {
    final cacheKey = _cachePrefix + key;
    final cacheData = {
      'value': value,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'expireAt': duration != null
          ? DateTime.now().add(duration).millisecondsSinceEpoch
          : null,
    };
    await _storage.write(cacheKey, cacheData);
  }
  
  T? get<T>(String key) {
    final cacheKey = _cachePrefix + key;
    final cacheData = _storage.read<Map<String, dynamic>>(cacheKey);
    
    if (cacheData == null) return null;
    
    final expireAt = cacheData['expireAt'] as int?;
    if (expireAt != null) {
      final now = DateTime.now().millisecondsSinceEpoch;
      if (now > expireAt) {
        remove(key);
        return null;
      }
    }
    
    return cacheData['value'] as T?;
  }
  
  Future<void> remove(String key) async {
    final cacheKey = _cachePrefix + key;
    await _storage.remove(cacheKey);
  }
  
  Future<void> clear() async {
    final keys = _storage.getKeys();
    for (final key in keys) {
      if (key.startsWith(_cachePrefix)) {
        await _storage.remove(key);
      }
    }
  }
  
  bool has(String key) {
    final cacheKey = _cachePrefix + key;
    return _storage.hasData(cacheKey);
  }
  
  bool isExpired(String key) {
    final cacheKey = _cachePrefix + key;
    final cacheData = _storage.read<Map<String, dynamic>>(cacheKey);
    
    if (cacheData == null) return true;
    
    final expireAt = cacheData['expireAt'] as int?;
    if (expireAt == null) return false;
    
    final now = DateTime.now().millisecondsSinceEpoch;
    return now > expireAt;
  }
  
  Future<void> setString(String key, String value, {Duration? duration}) async {
    await set(key, value, duration: duration);
  }
  
  String? getString(String key) {
    return get<String>(key);
  }
  
  Future<void> setInt(String key, int value, {Duration? duration}) async {
    await set(key, value, duration: duration);
  }
  
  int? getInt(String key) {
    return get<int>(key);
  }
  
  Future<void> setBool(String key, bool value, {Duration? duration}) async {
    await set(key, value, duration: duration);
  }
  
  bool? getBool(String key) {
    return get<bool>(key);
  }
  
  Future<void> setDouble(String key, double value, {Duration? duration}) async {
    await set(key, value, duration: duration);
  }
  
  double? getDouble(String key) {
    return get<double>(key);
  }
  
  Future<void> setList<T>(String key, List<T> value, {Duration? duration}) async {
    await set(key, value, duration: duration);
  }
  
  List<T>? getList<T>(String key) {
    return get<List<T>>(key);
  }
  
  Future<void> setMap(String key, Map<String, dynamic> value, {Duration? duration}) async {
    await set(key, value, duration: duration);
  }
  
  Map<String, dynamic>? getMap(String key) {
    return get<Map<String, dynamic>>(key);
  }
}
