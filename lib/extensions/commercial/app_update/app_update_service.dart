library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dio/dio.dart';

class AppVersionInfo {
  final String currentVersion;
  final String latestVersion;
  final bool needUpdate;
  final bool forceUpdate;
  final String? updateUrl;
  final String? updateLog;
  
  AppVersionInfo({
    required this.currentVersion,
    required this.latestVersion,
    required this.needUpdate,
    this.forceUpdate = false,
    this.updateUrl,
    this.updateLog,
  });
}

class AppUpdateService extends GetxService {
  final Dio _dio = Dio();
  PackageInfo? _packageInfo;
  
  String get currentVersion => _packageInfo?.version ?? '1.0.0';
  String get currentBuildNumber => _packageInfo?.buildNumber ?? '1';
  String get appName => _packageInfo?.appName ?? 'App';
  String get packageName => _packageInfo?.packageName ?? '';
  
  @override
  Future<void> onInit() async {
    super.onInit();
    _packageInfo = await PackageInfo.fromPlatform();
  }
  
  Future<AppVersionInfo?> checkUpdate({
    String? updateUrl,
  }) async {
    try {
      final url = updateUrl ?? 'https://api.example.com/version/check';
      
      final response = await _dio.get(url, queryParameters: {
        'version': currentVersion,
        'platform': GetPlatform.isIOS ? 'ios' : 'android',
        'buildNumber': currentBuildNumber,
      });
      
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;
        final latestVersion = data['latestVersion'] ?? currentVersion;
        final needUpdate = _compareVersions(latestVersion, currentVersion) > 0;
        
        return AppVersionInfo(
          currentVersion: currentVersion,
          latestVersion: latestVersion,
          needUpdate: needUpdate,
          forceUpdate: data['forceUpdate'] ?? false,
          updateUrl: data['updateUrl'],
          updateLog: data['updateLog'],
        );
      }
      
      return null;
    } catch (e) {
      print('[AppUpdate] Error checking update: $e');
      return null;
    }
  }
  
  int _compareVersions(String v1, String v2) {
    final parts1 = v1.split('.').map((e) => int.tryParse(e) ?? 0).toList();
    final parts2 = v2.split('.').map((e) => int.tryParse(e) ?? 0).toList();
    
    for (var i = 0; i < 3; i++) {
      final p1 = i < parts1.length ? parts1[i] : 0;
      final p2 = i < parts2.length ? parts2[i] : 0;
      
      if (p1 > p2) return 1;
      if (p1 < p2) return -1;
    }
    
    return 0;
  }
  
  Future<void> openAppStore({String? iosUrl, String? androidUrl}) async {
    String url;
    
    if (GetPlatform.isIOS) {
      url = iosUrl ?? 'https://apps.apple.com/app/id123456789';
    } else if (GetPlatform.isAndroid) {
      url = androidUrl ?? 'market://details?id=$packageName';
    } else {
      return;
    }
    
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
  
  Future<void> downloadAndInstall(String downloadUrl) async {
    if (GetPlatform.isAndroid) {
      print('[AppUpdate] Downloading APK from: $downloadUrl');
    } else {
      await openAppStore();
    }
  }
  
  Future<void> showUpdateDialog(AppVersionInfo versionInfo) async {
    await Get.dialog(
      AlertDialog(
        title: const Text('发现新版本'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('最新版本: ${versionInfo.latestVersion}'),
            const SizedBox(height: 8),
            Text('当前版本: ${versionInfo.currentVersion}'),
            if (versionInfo.updateLog != null) ...[
              const SizedBox(height: 16),
              const Text('更新内容:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(versionInfo.updateLog!),
            ],
          ],
        ),
        actions: [
          if (!versionInfo.forceUpdate)
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('稍后提醒'),
            ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              if (versionInfo.updateUrl != null) {
                downloadAndInstall(versionInfo.updateUrl!);
              } else {
                openAppStore();
              }
            },
            child: const Text('立即更新'),
          ),
        ],
      ),
      barrierDismissible: !versionInfo.forceUpdate,
    );
  }
}
