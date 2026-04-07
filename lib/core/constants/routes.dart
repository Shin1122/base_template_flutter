/// 路由常量定义文件
/// 
/// 【文件作用】
/// 统一管理应用内所有路由路径，便于维护和调用
/// 
/// 【使用方式】
/// - 跳转页面：Get.toNamed(Routes.home)
/// - 替换页面：Get.offNamed(Routes.login)
/// - 清空栈并跳转：Get.offAllNamed(Routes.home)
/// 
/// 【设计理念】
/// 使用静态常量字符串定义路由路径，避免硬编码
/// 便于后期修改路由路径时只需修改一处
/// 
/// 【命名规范】
/// 路由名称使用小驼峰命名法，路径使用小写+下划线
class Routes {
  /// 私有构造函数，防止实例化
  Routes._();

  /// 启动页/闪屏页
  /// 
  /// 应用启动时首先展示的页面
  /// 用于加载初始化数据和判断首次启动
  /// 自动跳转到引导页或主页
  static const String splash = '/splash';
  
  /// 引导页/欢迎页
  /// 
  /// 首次启动应用时展示的功能介绍页面
  /// 展示应用核心功能和使用说明
  /// 完成后跳转到登录页
  static const String onboarding = '/onboarding';
  
  /// 登录页
  /// 
  /// 用户登录入口
  /// 支持账号密码登录、第三方登录等
  static const String login = '/login';
  
  /// 注册页
  /// 
  /// 新用户注册页面
  /// 收集用户基本信息创建账号
  static const String register = '/register';
  
  /// 主页
  /// 
  /// 应用主页面，包含底部Tab导航
  /// 集成首页、发现、消息、个人中心等模块
  static const String home = '/home';
  
  /// 个人中心页
  /// 
  /// 展示用户个人信息和相关功能入口
  /// 包括头像、昵称、设置、VIP等
  static const String profile = '/profile';
  
  /// 设置页
  /// 
  /// 应用设置页面
  /// 包括主题切换、通知设置、隐私设置等
  static const String settings = '/settings';
  
  /// VIP会员页
  /// 
  /// VIP会员购买页面
  /// 展示会员套餐和支付入口
  /// 支付功能需要自行接入
  static const String vip = '/vip';
  
  /// 忘记密码页
  /// 
  /// 密码重置页面
  /// 通过手机验证码重置密码
  static const String forgotPassword = '/forgot-password';
  
  /// 验证码登录页
  /// 
  /// 手机验证码登录页面
  /// 未注册手机号自动创建账号
  static const String phoneLogin = '/phone-login';
  
  /// 消息中心页
  /// 
  /// 消息列表页面
  /// 展示系统消息、通知消息等
  static const String message = '/message';
  
  /// 意见反馈页
  /// 
  /// 用户反馈页面
  /// 支持功能建议和问题上报
  static const String feedback = '/feedback';
  
  /// 工程化功能演示页
  /// 
  /// 展示工程化功能的使用方法
  /// 包括网络监控、缓存、工具类等
  static const String engineeringDemo = '/engineering-demo';
  
  /// 搜索页
  /// 
  /// 通用搜索页面
  /// 支持自定义搜索逻辑
  static const String search = '/search';
  
  /// WebView页面
  /// 
  /// 网页浏览页面
  /// 支持加载网页内容
  static const String webview = '/webview';
}
