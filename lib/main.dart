// 应用入口文件
// 
// ## 文件说明
// 本文件是 Flutter 应用的入口文件，负责应用的启动和初始化。
// 包括 Flutter 绑定初始化、服务初始化、系统配置等。
// 
// ## 设计理念
// - **异步初始化**：支持异步服务的初始化
// - **服务预加载**：在应用启动前加载必要的服务
// - **系统配置**：设置屏幕方向、状态栏样式等
// - **全局包裹**：包裹全局功能组件（Toast、ScreenUtil等）
// 
// ## 主要功能
// 1. 初始化 Flutter 绑定
// 2. 设置屏幕方向（仅竖屏）
// 3. 配置系统 UI 样式
// 4. 初始化核心服务（存储、数据库、网络）
// 5. 启动应用根组件
// 
// ## 启动流程
// 
// ```
// main()
//   ↓
// WidgetsFlutterBinding.ensureInitialized()
//   ↓
// SystemChrome.setPreferredOrientations() // 设置屏幕方向
//   ↓
// SystemChrome.setSystemUIOverlayStyle() // 设置系统UI样式
//   ↓
// StorageService.init() // 初始化存储服务
//   ↓
// IsarService.instance // 初始化数据库
//   ↓
// ApiService().init() // 初始化网络服务
//   ↓
// runApp(AppRoot()) // 启动应用
// ```
// 
// ## 使用示例
// 
// ### 正常启动
// ```dart
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await initServices();
//   runApp(const AppRoot());
// }
// ```
// 
// ### 添加新服务初始化
// ```dart
// Future<void> initServices() async {
//   // 初始化存储服务
//   await StorageService.init();
//   
//   // 初始化数据库
//   await IsarService.instance;
//   
//   // 初始化网络服务
//   ApiService().init();
//   
//   // 添加新服务
//   await FirebaseApp.initializeApp();
//   await PushNotificationService.init();
// }
// ```
// 
// ## 注意事项
// - 必须先调用 WidgetsFlutterBinding.ensureInitialized()
// - 异步服务初始化要使用 await
// - 屏幕方向设置要在 runApp 之前
// - 系统UI样式设置要在 runApp 之前
// 
// ## 相关文件
// - [app.dart]：应用根组件
// - [storage_service.dart]：存储服务
// - [isar_service.dart]：数据库服务
// - [api_service.dart]：网络服务
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oktoast/oktoast.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'app.dart';
import 'core/services/api_service.dart';
import 'core/services/isar_service.dart';
import 'core/services/storage_service.dart';
import 'core/services/network_service.dart';
import 'core/services/global_controller.dart';
import 'core/services/cache_service.dart';
import 'core/services/permission_service.dart';
import 'core/services/i18n_service.dart';
import 'core/constants/template_config.dart';

/// 应用入口函数
/// 
/// 这是 Flutter 应用的主入口函数，应用启动时首先执行。
/// 使用 async 关键字支持异步初始化。
/// 
/// ## 执行流程
/// 1. 确保 Flutter 绑定初始化
/// 2. 设置屏幕方向（仅竖屏）
/// 3. 设置系统 UI 样式
/// 4. 初始化核心服务
/// 5. 启动应用根组件
/// 
/// ## 为什么使用 async
/// 
/// 因为服务初始化（如 StorageService.init()）是异步操作，
/// 需要使用 async/await 确保初始化完成后再启动应用。
/// 
/// ## 示例
/// ```dart
/// void main() async {
///   // 初始化代码...
///   runApp(const AppRoot());
/// }
/// ```
void main() async {
  /// 确保 Flutter 绑定初始化
  /// 
  /// 在执行任何平台通道代码之前，必须调用此方法。
  /// 这是因为 main 函数使用了 async，在异步操作之前需要确保绑定已初始化。
  /// 
  /// 如果不调用此方法，可能会出现以下错误：
  /// - "ServicesBinding.defaultBinaryMessenger was accessed before the binding was initialized"
  /// - "Platform channel calls before the binding was initialized"
  /// 
  /// 必须在以下情况调用：
  /// - main 函数使用 async
  /// - 在 runApp 之前调用原生平台代码
  /// - 在 runApp 之前使用插件
  WidgetsFlutterBinding.ensureInitialized();

  /// 设置屏幕方向
  /// 
  /// 限制应用只能在竖屏模式下运行。
  /// 
  /// 支持的方向：
  /// - DeviceOrientation.portraitUp：竖屏正向（Home键在下）
  /// - DeviceOrientation.portraitDown：竖屏反向（Home键在上）
  /// - DeviceOrientation.landscapeLeft：横屏左向（Home键在左）
  /// - DeviceOrientation.landscapeRight：横屏右向（Home键在右）
  /// 
  /// 如果需要支持横屏，可以添加：
  /// ```dart
  /// await SystemChrome.setPreferredOrientations([
  ///   DeviceOrientation.portraitUp,
  ///   DeviceOrientation.portraitDown,
  ///   DeviceOrientation.landscapeLeft,
  ///   DeviceOrientation.landscapeRight,
  /// ]);
  /// ```
  /// 
  /// 注意：
  /// - 此设置是异步的，需要使用 await
  /// - 要在 runApp 之前设置
  /// - iOS 需要在 Info.plist 中配置支持的屏幕方向
  /// - Android 需要在 AndroidManifest.xml 中配置
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  /// 设置系统 UI 样式
  /// 
  /// 配置状态栏和导航栏的样式。
  /// 
  /// 配置项：
  /// - statusBarColor：状态栏背景色（Android）
  /// - statusBarIconBrightness：状态栏图标亮度（Android）
  /// - statusBarBrightness：状态栏亮度（iOS）
  /// - systemNavigationBarColor：导航栏背景色（Android）
  /// - systemNavigationBarIconBrightness：导航栏图标亮度（Android）
  /// 
  /// 示例：
  /// ```dart
  /// SystemChrome.setSystemUIOverlayStyle(
  ///   const SystemUiOverlayStyle(
  ///     statusBarColor: Colors.transparent, // 透明状态栏
  ///     statusBarIconBrightness: Brightness.dark, // 深色图标
  ///     systemNavigationBarColor: Colors.white, // 白色导航栏
  ///   ),
  /// );
  /// ```
  /// 
  /// 注意：
  /// - 此设置是同步的，不需要 await
  /// - iOS 和 Android 的状态栏处理方式不同
  /// - 可以在应用中动态更改
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      /// 状态栏背景色
      /// 
      /// 设置为透明，让内容可以延伸到状态栏下方。
      /// 这样可以实现沉浸式状态栏效果。
      statusBarColor: Colors.transparent,
      
      /// 状态栏图标亮度
      /// 
      /// 设置为深色，图标和文字会显示为深色。
      /// 适用于浅色背景的状态栏。
      /// 
      /// 可选值：
      /// - Brightness.dark：深色图标（适用于浅色背景）
      /// - Brightness.light：浅色图标（适用于深色背景）
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  /// 初始化 GetStorage 存储服务
  /// 
  /// GetStorage 是一个轻量级的本地存储解决方案。
  /// 用于存储简单的键值对数据，如用户偏好设置、应用配置等。
  /// 
  /// 特点：
  /// - 轻量级，性能好
  /// - 支持加密存储
  /// - 支持同步读写
  /// 
  /// 使用示例：
  /// ```dart
  /// // 写入数据
  /// StorageService.write('key', 'value');
  /// 
  /// // 读取数据
  /// final value = StorageService.read<String>('key');
  /// 
  /// // 删除数据
  /// StorageService.remove('key');
  /// ```
  /// 
  /// 注意：
  /// - 必须在使用前初始化
  /// - 不适合存储大量数据
  /// - 敏感数据需要加密
  await StorageService.init();
  
  /// 初始化 Isar 数据库
  /// 
  /// Isar 是一个高性能的 NoSQL 数据库。
  /// 用于存储复杂的数据结构，如用户信息、聊天记录等。
  /// 
  /// 特点：
  /// - 高性能，支持索引和查询
  /// - 支持加密
  /// - 支持全文搜索
  /// - 跨平台
  /// 
  /// 使用示例：
  /// ```dart
  /// // 获取 Isar 实例
  /// final isar = IsarService.instance;
  /// 
  /// // 写入数据
  /// await isar.writeTxn(() async {
  ///   await isar.users.put(user);
  /// });
  /// 
  /// // 查询数据
  /// final user = await isar.users.get(id);
  /// ```
  /// 
  /// 注意：
  /// - 必须在使用前初始化
  /// - 数据模型需要使用 @Collection 注解
  /// - 需要运行 build_runner 生成代码
  await IsarService.instance;
  
  /// 初始化 API 服务
  /// 
  /// ApiService 是网络请求的封装服务。
  /// 基于 Dio 实现，提供统一的网络请求接口。
  /// 
  /// 功能：
  /// - 配置基础 URL
  /// - 配置拦截器（日志、认证等）
  /// - 配置超时时间
  /// - 统一错误处理
  /// 
  /// 使用示例：
  /// ```dart
  /// // GET 请求
  /// final response = await ApiService().get('/users');
  /// 
  /// // POST 请求
  /// final response = await ApiService().post('/login', data: {
  ///   'username': 'admin',
  ///   'password': '123456',
  /// });
  /// ```
  /// 
  /// 注意：
  /// - 需要在 app_config.dart 中配置 API_BASE_URL
  /// - 生产环境需要配置 HTTPS
  ApiService().init();
  
  /// 初始化网络状态检测服务
  /// 
  /// 监听网络连接状态变化
  if (TemplateConfig.enableNetworkMonitor) {
    Get.put(NetworkService());
  }
  
  /// 初始化全局状态控制器
  /// 
  /// 管理全局加载状态和错误处理
  if (TemplateConfig.enableGlobalLoading) {
    Get.put(GlobalController());
  }
  
  /// 初始化缓存服务
  /// 
  /// 提供数据缓存功能
  if (TemplateConfig.enableCacheService) {
    Get.put(CacheService());
  }
  
  /// 初始化权限服务
  /// 
  /// 封装权限请求功能
  if (TemplateConfig.enablePermissionService) {
    Get.put(PermissionService());
  }
  
  /// 初始化国际化服务
  /// 
  /// 基于GetX的多语言支持，提供中英文双语切换。
  /// 
  /// 功能特点：
  /// - 支持中文（zh_CN）和英文（en_US）
  /// - 支持参数插值（如 "欢迎 {name}"）
  /// - 提供 .tr() 扩展方法，使用简洁
  /// - 支持跟随系统语言
  /// 
  /// 使用示例：
  /// ```dart
  /// // 在 Widget 中使用
  /// Text('common_loading'.tr()) // 显示 "加载中..." 或 "Loading..."
  /// 
  /// // 切换语言
  /// I18nService.to.setLocale(const Locale('en', 'US'));
  /// ```
  if (TemplateConfig.enableI18n) {
    Get.put(I18nService());
    
    final savedLanguage = StorageService.read<String>('app_language');
    if (savedLanguage != null) {
      final parts = savedLanguage.split('_');
      if (parts.length == 2) {
        I18nService.to.setLocale(Locale(parts[0], parts[1]));
      }
    } else {
      I18nService.to.followSystem();
    }
  }

  /// 启动应用
  /// 
  /// 将应用根组件 [AppRoot] 附加到屏幕上。
  /// 这是 Flutter 应用的启动点。
  /// 
  /// 执行后：
  /// - Flutter 引擎开始运行
  /// - 应用 UI 开始渲染
  /// - 应用进入事件循环
  /// 
  /// 注意：
  /// - runApp 后的代码不会执行（除非在 runApp 之前有未完成的异步操作）
  /// - runApp 会将给定的组件附加到屏幕上
  /// - 通常只需要调用一次 runApp
  runApp(const AppRoot());
}

/// 应用根组件
/// 
/// 这是应用的根组件，包裹了全局功能组件。
/// 提供全局的 Toast 提示和屏幕适配功能。
/// 
/// ## 组件结构
/// ```
/// AppRoot (StatelessWidget)
/// └── OKToast (全局 Toast)
///     └── ScreenUtilInit (屏幕适配)
///         └── App (应用根组件)
/// ```
/// 
/// ## 功能说明
/// 
/// ### OKToast
/// - 提供全局 Toast 提示功能
/// - 可以在任何地方调用 showToast()
/// - 支持自定义样式和位置
/// 
/// ### ScreenUtilInit
/// - 提供屏幕适配功能
/// - 根据设计稿尺寸自动缩放
/// - 支持 .w、.h、.sp 等扩展方法
/// 
/// ## 使用示例
/// 
/// ### 显示 Toast
/// ```dart
/// // 在任何地方调用
/// showToast('操作成功');
/// 
/// // 自定义 Toast
/// showToast(
///   '这是一条消息',
///   duration: Duration(seconds: 3),
///   position: ToastPosition.bottom,
/// );
/// ```
/// 
/// ### 使用屏幕适配
/// ```dart
/// Container(
///   width: 100.w,  // 根据设计稿宽度缩放
///   height: 50.h,  // 根据设计稿高度缩放
///   child: Text(
///     'Hello',
///     style: TextStyle(fontSize: 14.sp), // 根据设计稿字体大小缩放
///   ),
/// )
/// ```
class AppRoot extends StatelessWidget {
  /// 构造函数
  /// 
  /// 使用 const 构造函数，提高性能。
  /// [key] 参数用于在 Widget 树中标识此组件。
  const AppRoot({super.key});

  /// 构建应用根组件
  /// 
  /// 创建应用的根组件树，包含全局功能包裹器。
  /// 
  /// ## 组件层级
  /// 1. OKToast：最外层，提供全局 Toast 功能
  /// 2. ScreenUtilInit：中间层，提供屏幕适配功能
  /// 3. App：最内层，应用根组件
  /// 
  /// ## 为什么这样包裹
  /// 
  /// - OKToast 在最外层，确保 Toast 可以显示在任何组件之上
  /// - ScreenUtilInit 在中间层，确保所有子组件都可以使用屏幕适配
  /// - App 在最内层，作为应用的实际内容
  /// 
  /// ## 返回值
  /// 返回配置好的组件树。
  @override
  Widget build(BuildContext context) {
    return OKToast(
      /// 使用 ScreenUtil 初始化
      /// 
      /// ScreenUtilInit 是 flutter_screenutil 包提供的屏幕适配组件。
      /// 它会根据设计稿尺寸自动计算缩放比例。
      child: ScreenUtilInit(
        /// 设计稿尺寸
        /// 
        /// 这是设计稿的基准尺寸，单位是 dp。
        /// 所有使用 .w、.h、.sp 的尺寸都会根据这个基准进行缩放。
        /// 
        /// 常用设计稿尺寸：
        /// - iPhone 6/7/8: 375 x 667
        /// - iPhone X: 375 x 812
        /// - iPhone 11 Pro Max: 414 x 896
        /// 
        /// 注意：
        /// - 宽度（375）用于计算 .w 缩放
        /// - 高度（812）用于计算 .h 缩放
        /// - 建议与设计师使用的设计稿尺寸一致
        designSize: const Size(375, 812),
        
        /// 是否根据系统字体缩放
        /// 
        /// 当为 true 时，字体大小会考虑系统的字体缩放设置。
        /// 这样用户在系统设置中调整字体大小时，应用内的字体也会相应调整。
        /// 
        /// 建议设置为 true，以提供更好的用户体验。
        minTextAdapt: true,
        
        /// 是否支持分屏
        /// 
        /// 当为 true 时，在分屏模式下也能正确计算屏幕尺寸。
        /// 建议设置为 true，以支持平板和分屏模式。
        splitScreenMode: true,
        
        /// 应用根组件
        /// 
        /// builder 函数返回应用的根组件。
        /// [context] 是 BuildContext，[child] 是 ScreenUtilInit 的子组件（通常为 null）。
        /// 
        /// 返回 [App] 组件，这是配置好的 GetMaterialApp。
        builder: (context, child) => const App(),
      ),
    );
  }
}
