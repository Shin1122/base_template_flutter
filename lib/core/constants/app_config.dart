/// 应用全局配置文件
/// 
/// 【文件作用】
/// 管理应用级别的配置项，如VIP开关、API地址、应用名称等
/// 提供全局可访问的配置参数
/// 
/// 【使用场景】
/// - 控制功能模块的显示隐藏（如VIP功能）
/// - 配置API服务器地址
/// - 设置应用名称和调试模式
/// 
/// 【设计理念】
/// 使用静态变量和静态方法实现全局配置
/// 支持运行时动态修改配置值
/// 便于在不同环境（开发/测试/生产）切换配置
/// 
/// 【注意事项】
/// 配置修改后立即生效，无需重启应用
/// 敏感配置（如API密钥）建议使用环境变量管理
class AppConfig {
  /// 私有构造函数，防止实例化
  AppConfig._();

  /// VIP功能是否启用
  /// 
  /// 控制应用内VIP相关功能的显示
  /// - true: 显示VIP入口和功能
  /// - false: 隐藏所有VIP相关内容
  /// 
  /// 【使用示例】
  /// ```dart
  /// if (AppConfig.isVipEnabled) {
  ///   // 显示VIP按钮
  /// }
  /// ```
  static bool get isVipEnabled => _isVipEnabled;
  static bool _isVipEnabled = true;

  /// API基础地址
  /// 
  /// 后端API服务器的基础URL
  /// 所有网络请求都会基于此地址
  /// 
  /// 【格式要求】
  /// 必须以http://或https://开头
  /// 结尾不要带斜杠
  /// 
  /// 【示例】
  /// - 开发环境: http://192.168.1.100:8080
  /// - 生产环境: https://api.example.com
  static String get apiBaseUrl => _apiBaseUrl;
  static String _apiBaseUrl = 'https://api.example.com';

  /// 应用名称
  /// 
  /// 显示在应用各处的名称
  /// 如启动页、关于页面、系统通知等
  static String get appName => _appName;
  static String _appName = 'Base Template';

  /// 是否调试模式
  /// 
  /// 控制调试相关功能的开关
  /// - true: 开启日志输出、调试工具等
  /// - false: 关闭调试功能，提升性能
  /// 
  /// 【建议】
  /// 开发环境设为true，生产环境设为false
  static bool get isDebug => _isDebug;
  static bool _isDebug = true;

  /// 设置VIP功能开关
  /// 
  /// 【参数】
  /// - enabled: 是否启用VIP功能
  /// 
  /// 【使用场景】
  /// - 根据用户权限动态控制VIP功能
  /// - A/B测试时控制功能开关
  static void setVipEnabled(bool enabled) {
    _isVipEnabled = enabled;
  }

  /// 设置API基础地址
  /// 
  /// 【参数】
  /// - url: API服务器地址
  /// 
  /// 【使用场景】
  /// - 切换开发/测试/生产环境
  /// - 动态配置服务器地址
  static void setApiBaseUrl(String url) {
    _apiBaseUrl = url;
  }

  /// 设置应用名称
  /// 
  /// 【参数】
  /// - name: 应用名称
  /// 
  /// 【使用场景】
  /// - 白标应用动态设置名称
  /// - 多品牌应用切换
  static void setAppName(String name) {
    _appName = name;
  }

  /// 设置调试模式
  /// 
  /// 【参数】
  /// - debug: 是否开启调试模式
  /// 
  /// 【使用场景】
  /// - 根据构建类型自动设置
  /// - 运行时动态切换调试状态
  static void setDebug(bool debug) {
    _isDebug = debug;
  }
}
