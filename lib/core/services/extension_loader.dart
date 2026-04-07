library;

import 'package:get/get.dart';
import '../constants/extensions_config.dart';
import 'base_service.dart';

class ExtensionLoader {
  static final ExtensionLoader _instance = ExtensionLoader._internal();
  factory ExtensionLoader() => _instance;
  ExtensionLoader._internal();
  
  final Map<String, BaseService> _loadedExtensions = {};
  
  Map<String, BaseService> get loadedExtensions => Map.unmodifiable(_loadedExtensions);
  
  Future<void> loadExtensions() async {
    final extensions = ExtensionsConfig.enabledExtensions;
    
    for (final extensionName in extensions) {
      await _loadExtension(extensionName);
    }
  }
  
  Future<void> _loadExtension(String extensionName) async {
    if (_loadedExtensions.containsKey(extensionName)) {
      return;
    }
    
    try {
      final service = await _createExtensionService(extensionName);
      if (service != null) {
        await service.onInit();
        _loadedExtensions[extensionName] = service;
        Get.put(service, tag: extensionName);
        print('[ExtensionLoader] Loaded extension: $extensionName');
      }
    } catch (e) {
      print('[ExtensionLoader] Failed to load extension $extensionName: $e');
    }
  }
  
  Future<BaseService?> _createExtensionService(String extensionName) async {
    return null;
  }
  
  T? getExtension<T extends BaseService>(String extensionName) {
    try {
      return Get.find<T>(tag: extensionName);
    } catch (e) {
      return null;
    }
  }
  
  bool isExtensionLoaded(String extensionName) {
    return _loadedExtensions.containsKey(extensionName);
  }
  
  Future<void> unloadExtension(String extensionName) async {
    final service = _loadedExtensions[extensionName];
    if (service != null) {
      await service.onDispose();
      _loadedExtensions.remove(extensionName);
      Get.delete(tag: extensionName);
    }
  }
  
  Future<void> unloadAll() async {
    final extensionNames = _loadedExtensions.keys.toList();
    for (final name in extensionNames) {
      await unloadExtension(name);
    }
  }
}
