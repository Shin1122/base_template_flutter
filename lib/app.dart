// 应用根组件配置文件
// 
// ## 文件说明
// 本文件是 Flutter 应用的根组件配置文件，负责配置应用的全局设置。
// 包括主题配置、路由管理、国际化等核心功能的初始化。
// 
// ## 设计理念
// - **集中配置**：所有全局配置集中在一个文件中管理
// - **路由分离**：路由配置独立管理，便于维护
// - **主题统一**：统一管理亮色和暗色主题
// - **依赖注入**：使用 GetX 的 Bindings 进行依赖注入
// 
// ## 主要功能
// 1. 配置 GetMaterialApp 作为应用根组件
// 2. 管理应用主题（亮色/暗色）
// 3. 配置页面路由和路由守卫
// 4. 初始化全局控制器
// 5. 设置应用标题和调试模式
// 
// ## 使用示例
// 
// ### 在 main.dart 中使用
// ```dart
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await initServices();
//   runApp(const App());
// }
// ```
// 
// ### 路由跳转
// ```dart
// // 跳转到指定页面
// Get.toNamed(Routes.home);
// 
// // 替换当前页面
// Get.offNamed(Routes.login);
// 
// // 清空所有页面并跳转
// Get.offAllNamed(Routes.home);
// 
// // 返回上一页
// Get.back();
// ```
// 
// ### 主题切换
// ```dart
// // 获取主题控制器
// final themeController = Get.find<ThemeController>();
// 
// // 切换主题
// themeController.toggleTheme();
// 
// // 设置指定主题
// themeController.setTheme(ThemeMode.dark);
// ```
// 
// ## 路由配置说明
// 
// 每个路由页面都配置了对应的 Binding，用于注入该页面所需的控制器：
// 
// ```dart
// GetPage(
//   name: Routes.home,
//   page: () => const HomePage(),
//   binding: BindingsBuilder(() {
//     Get.put(HomeController());
//     Get.put(ProfileController());
//   }),
// )
// ```
// 
// 这样在进入页面时，控制器会自动创建；退出页面时，控制器会自动销毁。
// 
// ## 注意事项
// - 确保在使用前已初始化所有必要的服务
// - 路由名称使用 [Routes] 类中定义的常量
// - 主题控制器需要在 [App] 组件构建时注册
// - 使用 GetX 的路由管理，支持路由动画和中间件
// 
// ## 相关文件
// - [main.dart]：应用入口文件
// - [routes.dart]：路由常量定义
// - [theme_data.dart]：主题配置
// - [theme_controller.dart]：主题控制器
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'core/constants/routes.dart';
import 'core/theme/theme_data.dart';
import 'core/theme/theme_controller.dart';
import 'core/i18n/index.dart';
import 'features/splash/splash_page.dart';
import 'features/onboarding/onboarding_page.dart';
import 'features/auth/auth_page.dart';
import 'features/auth/forgot_password_page.dart';
import 'features/auth/phone_login_page.dart';
import 'features/home/home_page.dart';
import 'features/profile/profile_page.dart';
import 'features/settings/settings_page.dart';
import 'features/vip/vip_page.dart';
import 'features/message/message_page.dart';
import 'features/feedback/feedback_page.dart';
import 'features/engineering_demo/engineering_demo_page.dart';
import 'features/common/search_page.dart';
import 'features/common/webview_page.dart';

/// 应用根组件
/// 
/// 这是 Flutter 应用的根组件，继承自 StatelessWidget。
/// 负责配置 GetMaterialApp 和初始化全局状态。
/// 
/// ## 组件结构
/// ```
/// App (StatelessWidget)
/// └── GetMaterialApp
///     ├── title: 'Base Template'
///     ├── debugShowCheckedModeBanner: false
///     ├── theme: AppTheme.lightTheme
///     ├── darkTheme: AppTheme.darkTheme
///     ├── themeMode: ThemeMode.system
///     ├── initialRoute: Routes.splash
///     └── getPages: [...]
/// ```
/// 
/// ## 核心功能
/// 1. **主题管理**：支持亮色/暗色主题自动切换
/// 2. **路由管理**：使用 GetX 路由，支持页面转场动画
/// 3. **依赖注入**：通过 Binding 自动注入控制器
/// 4. **国际化支持**：可扩展多语言支持
/// 
/// ## 使用示例
/// 
/// ```dart
/// // 在 main.dart 中启动应用
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialized();
///   await initServices();
///   runApp(const App());
/// }
/// ```
class App extends StatelessWidget {
  /// 构造函数
  /// 
  /// 使用 const 构造函数，提高性能。
  /// [key] 参数用于在 Widget 树中标识此组件。
  const App({super.key});

  /// 构建应用组件
  /// 
  /// 此方法在组件构建时调用，返回 GetMaterialApp 配置。
  /// 
  /// ## 执行流程
  /// 1. 注册主题控制器 [ThemeController]
  /// 2. 配置 GetMaterialApp
  /// 3. 设置主题和路由
  /// 
  /// ## 控制器注册
  /// ```dart
  /// Get.put(ThemeController());
  /// ```
  /// 使用 Get.put 注册全局控制器，可以在任何地方通过 Get.find 获取。
  /// 
  /// ## 返回值
  /// 返回配置好的 GetMaterialApp 组件。
  @override
  Widget build(BuildContext context) {
    /// 注册主题控制器
    /// 
    /// 主题控制器是全局单例，负责管理应用的主题状态。
    /// 注册后可以在任何地方通过 Get.find<ThemeController>() 获取。
    /// 
    /// 示例：
    /// ```dart
    /// final themeController = Get.find<ThemeController>();
    /// themeController.toggleTheme();
    /// ```
    Get.put(ThemeController());

    return GetMaterialApp(
      /// 应用标题
      /// 
      /// 显示在任务切换器和应用信息中。
      /// 建议使用本地化字符串。
      title: 'Base Template',
      
      /// 隐藏调试标签
      /// 
      /// 在 release 模式下自动隐藏右上角的调试标签。
      /// debug 模式下也会隐藏，方便查看 UI 效果。
      debugShowCheckedModeBanner: false,
      
      /// 国际化翻译
      /// 
      /// 使用 I18nService 管理的多语言翻译实例。
      /// 支持 25 种语言，覆盖全球主要市场。
      /// 
      /// 支持的语言：
      /// - 东亚：简体中文、繁体中文（台湾/香港）、日语、韩语
      /// - 东南亚：英语、越南语、印尼语、泰语、马来语、菲律宾语
      /// - 南亚：印地语
      /// - 欧洲：法语、德语、西班牙语、葡萄牙语、意大利语、俄语、波兰语、荷兰语
      /// - 美洲：巴西葡萄牙语、阿根廷西班牙语、墨西哥西班牙语
      /// - 中东：阿拉伯语、土耳其语
      /// 
      /// 使用方式：
      /// 1. 在 main.dart 中初始化 I18nService
      /// 2. 通过 I18nService.to.setLocale() 切换语言
      /// 3. 在 Widget 中使用 'key'.tr() 获取翻译文本
      
      /// 当前语言
      /// 
      /// 默认使用中文，可以通过 I18nService.to.setLocale() 动态切换。
      locale: const Locale('zh', 'CN'),
      
      /// 语言回退
      /// 
      /// 当找不到当前语言的翻译时，回退到中文。
      fallbackLocale: const Locale('zh', 'CN'),
      
      /// 本地化委托
      /// 
      /// 提供 Flutter 框架所需的本地化内容：
      /// - MaterialLocalizations: Material 组件的本地化
      /// - WidgetsLocalizations: Widget 组件的本地化
      /// - CupertinoLocalizations: iOS 风格组件的本地化
      localizationsDelegates: [
        AppTranslationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      
      /// 支持的语言列表
      /// 
      /// 定义应用支持的所有语言（共 25 种）。
      /// 覆盖全球主要出海目标市场。
      supportedLocales: const [
        Locale('zh', 'CN'),
        Locale('zh', 'TW'),
        Locale('zh', 'HK'),
        Locale('en', 'US'),
        Locale('ja', 'JP'),
        Locale('ko', 'KR'),
        Locale('fr', 'FR'),
        Locale('de', 'DE'),
        Locale('es', 'ES'),
        Locale('pt', 'PT'),
        Locale('pt', 'BR'),
        Locale('es', 'AR'),
        Locale('es', 'MX'),
        Locale('ru', 'RU'),
        Locale('vi', 'VN'),
        Locale('id', 'ID'),
        Locale('th', 'TH'),
        Locale('ms', 'MY'),
        Locale('fil', 'PH'),
        Locale('hi', 'IN'),
        Locale('ar', 'SA'),
        Locale('tr', 'TR'),
        Locale('it', 'IT'),
        Locale('pl', 'PL'),
        Locale('nl', 'NL'),
      ],
      
      /// 亮色主题配置
      /// 
      /// 使用 [AppTheme.lightTheme] 定义的亮色主题。
      /// 包含颜色、字体、组件样式等配置。
      /// 
      /// 示例：
      /// ```dart
      /// theme: ThemeData(
      ///   primaryColor: Colors.blue,
      ///   scaffoldBackgroundColor: Colors.white,
      ///   // ... 其他配置
      /// ),
      /// ```
      theme: AppTheme.lightTheme,
      
      /// 暗色主题配置
      /// 
      /// 使用 [AppTheme.darkTheme] 定义的暗色主题。
      /// 当系统主题模式为暗色时自动应用。
      darkTheme: AppTheme.darkTheme,
      
      /// 主题模式
      /// 
      /// 设置应用的默认主题模式：
      /// - ThemeMode.system：跟随系统主题（默认）
      /// - ThemeMode.light：强制亮色主题
      /// - ThemeMode.dark：强制暗色主题
      /// 
      /// 可以通过 [ThemeController] 动态切换：
      /// ```dart
      /// Get.find<ThemeController>().setTheme(ThemeMode.dark);
      /// ```
      themeMode: ThemeMode.system,
      
      /// 初始路由
      /// 
      /// 应用启动时显示的第一个页面。
      /// 通常设置为启动页（Splash），在启动页中进行初始化判断。
      /// 
      /// 启动页会根据条件跳转到：
      /// - 首次启动 -> 引导页
      /// - 未登录 -> 登录页
      /// - 已登录 -> 主页
      initialRoute: Routes.splash,
      
      /// 路由配置列表
      /// 
      /// 定义应用中所有页面的路由配置。
      /// 每个路由包含：
      /// - name：路由名称（路径）
      /// - page：页面构建函数
      /// - binding：依赖注入配置
      /// 
      /// 使用 GetPage 配置路由，支持：
      /// - 路由动画
      /// - 路由守卫
      /// - 依赖注入
      /// - 路由参数传递
      getPages: [
        /// 启动页路由
        /// 
        /// 应用启动时显示的第一个页面。
        /// 负责判断应用状态并跳转到对应页面。
        /// 
        /// 功能：
        /// - 检查是否首次启动
        /// - 检查用户登录状态
        /// - 初始化必要数据
        /// 
        /// 控制器：
        /// - SplashController：管理启动逻辑
        GetPage(
          name: Routes.splash,
          page: () => const SplashPage(),
          binding: BindingsBuilder(() {
            Get.put(SplashController());
          }),
        ),
        
        /// 引导页路由
        /// 
        /// 首次启动应用时显示的功能介绍页面。
        /// 展示应用的主要功能和使用方法。
        /// 
        /// 功能：
        /// - 展示应用功能介绍
        /// - 用户滑动浏览
        /// - 完成后跳转到登录页
        /// 
        /// 控制器：
        /// - OnboardingController：管理引导页状态
        GetPage(
          name: Routes.onboarding,
          page: () => const OnboardingPage(),
          binding: BindingsBuilder(() {
            Get.put(OnboardingController());
          }),
        ),
        
        /// 登录页路由
        /// 
        /// 用户登录页面，支持账号密码登录。
        /// 
        /// 功能：
        /// - 账号密码登录
        /// - 表单验证
        /// - 跳转到注册页
        /// 
        /// 控制器：
        /// - AuthController：管理认证状态
        GetPage(
          name: Routes.login,
          page: () => const LoginPage(),
          binding: BindingsBuilder(() {
            Get.put(AuthController());
          }),
        ),
        
        /// 注册页路由
        /// 
        /// 用户注册页面，支持账号注册。
        /// 
        /// 注意：
        /// 当前使用 LoginPage 作为注册页，
        /// 后续可以创建独立的 RegisterPage。
        /// 
        /// 控制器：
        /// - AuthController：管理认证状态
        GetPage(
          name: Routes.register,
          page: () => const LoginPage(),
          binding: BindingsBuilder(() {
            Get.put(AuthController());
          }),
        ),
        
        /// 主页路由
        /// 
        /// 应用主页面，包含底部导航栏。
        /// 
        /// 功能：
        /// - 首页内容展示
        /// - 个人中心
        /// - 设置页面
        /// - 底部导航切换
        /// 
        /// 控制器：
        /// - HomeController：管理主页状态
        /// - ProfileController：管理个人中心
        /// - SettingsController：管理设置页面
        GetPage(
          name: Routes.home,
          page: () => const HomePage(),
          binding: BindingsBuilder(() {
            Get.put(HomeController());
            Get.put(ProfileController());
            Get.put(SettingsController());
          }),
        ),
        
        /// VIP页路由
        /// 
        /// VIP会员购买页面。
        /// 
        /// 功能：
        /// - 展示VIP权益
        /// - VIP套餐选择
        /// - 购买流程
        /// 
        /// 控制器：
        /// - VipController：管理VIP页面状态
        GetPage(
          name: Routes.vip,
          page: () => const VipPage(),
          binding: BindingsBuilder(() {
            Get.put(VipController());
          }),
        ),
        
        /// 忘记密码页路由
        /// 
        /// 密码重置页面。
        /// 
        /// 功能：
        /// - 手机验证码验证
        /// - 重置密码
        /// 
        /// 控制器：
        /// - ForgotPasswordController：管理忘记密码页状态
        GetPage(
          name: Routes.forgotPassword,
          page: () => const ForgotPasswordPage(),
          binding: BindingsBuilder(() {
            Get.put(ForgotPasswordController());
          }),
        ),
        
        /// 验证码登录页路由
        /// 
        /// 手机验证码登录页面。
        /// 
        /// 功能：
        /// - 手机号验证码登录
        /// - 未注册手机号自动注册
        /// 
        /// 控制器：
        /// - PhoneLoginController：管理验证码登录页状态
        GetPage(
          name: Routes.phoneLogin,
          page: () => const PhoneLoginPage(),
          binding: BindingsBuilder(() {
            Get.put(PhoneLoginController());
          }),
        ),
        
        /// 消息中心页路由
        /// 
        /// 消息列表页面。
        /// 
        /// 功能：
        /// - 系统消息
        /// - 通知消息
        /// - 活动推广
        /// 
        /// 控制器：
        /// - MessageController：管理消息页状态
        GetPage(
          name: Routes.message,
          page: () => const MessagePage(),
          binding: BindingsBuilder(() {
            Get.put(MessageController());
          }),
        ),
        
        /// 意见反馈页路由
        /// 
        /// 用户反馈页面。
        /// 
        /// 功能：
        /// - 功能建议
        /// - 问题上报
        /// - 图片上传
        /// 
        /// 控制器：
        /// - FeedbackController：管理反馈页状态
        GetPage(
          name: Routes.feedback,
          page: () => const FeedbackPage(),
          binding: BindingsBuilder(() {
            Get.put(FeedbackController());
          }),
        ),
        
        /// 工程化功能演示页路由
        /// 
        /// 展示工程化功能的使用方法。
        /// 
        /// 功能：
        /// - 网络状态监控
        /// - 全局状态管理
        /// - 缓存服务
        /// - 工具类演示
        /// - UI组件库
        GetPage(
          name: Routes.engineeringDemo,
          page: () => const EngineeringDemoPage(),
        ),
        
        /// 搜索页路由
        /// 
        /// 通用搜索页面。
        /// 
        /// 功能：
        /// - 关键词搜索
        /// - 搜索结果展示
        /// - 无结果提示
        GetPage(
          name: Routes.search,
          page: () => const SearchPage(),
        ),
        
        /// WebView页路由
        /// 
        /// 网页浏览页面。
        /// 
        /// 功能：
        /// - 加载网页内容
        /// - 页面标题显示
        /// - 刷新和分享
        GetPage(
          name: Routes.webview,
          page: () => WebviewPage(url: Get.arguments ?? ''),
        ),
      ],
    );
  }
}
