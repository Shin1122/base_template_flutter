/// 启动页/闪屏页
/// 
/// 【文件作用】
/// 应用启动时展示的过渡页面
/// 负责初始化检查和路由分发
/// 
/// 【使用场景】
/// - 应用冷启动时的第一个页面
/// - 执行初始化任务
/// - 判断首次启动状态
/// - 分发到不同入口页面
/// 
/// 【设计理念】
/// - 简洁的启动画面，展示品牌
/// - 后台执行初始化任务
/// - 自动判断跳转目标
/// - 平滑的过渡动画
/// 
/// 【架构说明】
/// - SplashController: 管理初始化逻辑
/// - SplashPage: 渲染启动页UI
/// 
/// 【页面流程】
/// ```
/// SplashPage
///    ├── 延迟2秒（展示Logo）
///    ├── 检查首次启动
///    ↓
///    ├── 首次启动 → OnboardingPage
///    └── 非首次启动 → HomePage
/// ```
/// 
/// 【使用示例】
/// ```dart
/// // 在main.dart中作为初始路由
/// initialRoute: Routes.splash
/// ```
/// 
/// 【注意事项】
/// - 延迟时间可根据实际需求调整
/// - 初始化任务应尽量快速
/// - 不要在此页面执行耗时操作
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/routes.dart';
import '../../data/repositories/settings_repository.dart';

/// 启动页控制器
/// 
/// 【作用】
/// 管理启动页的初始化逻辑和路由跳转
/// 
/// 【职责】
/// - 执行应用初始化
/// - 检查首次启动状态
/// - 决定跳转目标页面
/// 
/// 【生命周期】
/// - onInit: 自动执行初始化
/// 
/// 【初始化流程】
/// 1. 延迟2秒（展示启动画面）
/// 2. 读取首次启动状态
/// 3. 根据状态跳转到不同页面
/// 
/// 【使用示例】
/// ```dart
/// // 在页面中使用
/// class SplashPage extends GetView<SplashController> {
///   @override
///   Widget build(BuildContext context) {
///     // 控制器会自动执行初始化
///     return Scaffold(body: Center(child: Text('Loading...')));
///   }
/// }
/// ```
class SplashController extends GetxController {
  /// 设置仓库实例
  /// 
  /// 【作用】
  /// 提供应用设置的读取功能
  /// 
  /// 【使用场景】
  /// - 检查是否首次启动
  /// - 读取用户设置
  final SettingsRepository _settingsRepository = SettingsRepository();

  /// 初始化生命周期
  /// 
  /// 【作用】
  /// 控制器创建时自动执行初始化
  /// 
  /// 【调用时机】
  /// 控制器被Get.put()或Get.lazyPut()创建时
  /// 
  /// 【注意事项】
  /// 初始化是异步的，不会阻塞UI渲染
  @override
  void onInit() {
    super.onInit();
    _initApp();
  }

  /// 初始化应用
  /// 
  /// 【作用】
  /// 执行应用启动时的初始化任务
  /// 
  /// 【流程】
  /// 1. 延迟2秒（展示启动画面）
  /// 2. 读取应用设置
  /// 3. 判断首次启动状态
  /// 4. 跳转到相应页面
  /// 
  /// 【跳转逻辑】
  /// - 首次启动: 跳转到引导页
  /// - 非首次启动: 跳转到主页
  /// 
  /// 【注意事项】
  /// - 使用offAllNamed清空导航栈
  /// - settings为null时默认为首次启动
  Future<void> _initApp() async {
    await Future.delayed(const Duration(seconds: 2));

    final settings = await _settingsRepository.getSettings();

    if (settings?.isFirstLaunch ?? true) {
      Get.offAllNamed(Routes.onboarding);
    } else {
      Get.offAllNamed(Routes.home);
    }
  }
}

/// 启动页视图
/// 
/// 【作用】
/// 渲染启动页的UI界面
/// 
/// 【设计风格】
/// - 品牌色背景
/// - 居中的Logo和文字
/// - 底部加载指示器
/// 
/// 【组件结构】
/// Scaffold
/// └── Center
///       ├── Logo图标
///       ├── 应用名称
///       ├── 副标题
///       └── 加载指示器
/// 
/// 【展示内容】
/// - 应用Logo
/// - 应用名称
/// - 简短描述
/// - 加载动画
/// 
/// 【使用示例】
/// ```dart
/// // 在路由中使用
/// GetPage(
///   name: Routes.splash,
///   page: () => const SplashPage(),
///   binding: BindingsBuilder(() {
///     Get.lazyPut(() => SplashController());
///   }),
/// )
/// ```
class SplashPage extends GetView<SplashController> {
  /// 构造函数
  /// 
  /// 【参数】
  /// - key: Widget的标识key（可选）
  const SplashPage({super.key});

  /// 构建UI
  /// 
  /// 【作用】
  /// 构建启动页的完整UI
  /// 
  /// 【布局结构】
  /// Scaffold
  /// └── Center
  ///       └── Column
  ///             ├── Logo容器
  ///             ├── 应用名称
  ///             ├── 副标题
  ///             └── 加载指示器
  /// 
  /// 【样式特点】
  /// - Indigo主题色背景
  /// - 白色Logo和文字
  /// - 圆角Logo容器
  /// - 白色加载动画
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6366F1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.rocket_launch,
                size: 50,
                color: Color(0xFF6366F1),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Base Template',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '快速构建你的应用',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 32),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
