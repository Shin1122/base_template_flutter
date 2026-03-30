/// 主题控制器
/// 
/// 管理应用主题状态，支持亮色/暗色主题切换
/// 使用GetX的状态管理
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'theme_data.dart';

class ThemeController extends GetxController {
  /// 是否为暗色模式
  final _isDarkMode = false.obs;

  /// 获取当前是否为暗色模式
  bool get isDarkMode => _isDarkMode.value;

  /// 获取当前主题
  ThemeData get currentTheme => _isDarkMode.value ? AppTheme.darkTheme : AppTheme.lightTheme;

  /// 切换主题
  void toggleTheme() {
    _isDarkMode.value = !_isDarkMode.value;
    Get.changeTheme(currentTheme);
  }

  /// 设置暗色模式
  void setDarkMode(bool isDark) {
    _isDarkMode.value = isDark;
    Get.changeTheme(currentTheme);
  }
}
