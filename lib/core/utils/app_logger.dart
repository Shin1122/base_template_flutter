/// 日志工具类
/// 
/// 【文件作用】
/// 封装logger库，提供统一的日志输出接口
/// 支持不同级别的日志输出：debug、info、warning、error、fatal
/// 
/// 【设计理念】
/// - 单例模式确保全局只有一个Logger实例
/// - 统一日志格式，便于调试和问题排查
/// - 支持不同级别的日志输出
/// 
/// 【使用场景】
/// - 调试时输出变量值
/// - 记录应用运行状态
/// - 捕获和记录错误信息
/// 
/// 【注意事项】
/// - 生产环境建议关闭debug级别日志
/// - 敏感信息不要打印在日志中
/// - 日志会影响性能，不要在循环中大量使用
/// 
/// 【使用示例】
/// ```dart
/// // 调试日志
/// AppLogger.debug('用户登录: $username');
/// 
/// // 信息日志
/// AppLogger.info('应用启动完成');
/// 
/// // 警告日志
/// AppLogger.warning('网络连接不稳定');
/// 
/// // 错误日志
/// AppLogger.error('请求失败', error, stackTrace);
/// 
/// // 致命错误日志
/// AppLogger.fatal('应用崩溃', error, stackTrace);
/// ```
import 'package:logger/logger.dart' show Logger, PrettyPrinter;

/// 日志工具类
/// 
/// 封装Logger，提供统一的日志输出接口
class AppLogger {
  /// 私有构造函数，防止实例化
  AppLogger._();

  /// Logger实例
  /// 
  /// 【配置说明】
  /// - methodCount: 显示调用栈的方法数量，默认2
  /// - errorMethodCount: 错误时显示的调用栈方法数量，默认8
  /// - lineLength: 每行最大字符数，默认120
  /// - colors: 是否启用颜色，默认true
  /// - printEmojis: 是否打印emoji，默认true
  /// 
  /// 【说明】
  /// 使用PrettyPrinter格式化输出，便于阅读
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      /// 调用栈方法数量
      /// 显示调用日志的方法调用链
      methodCount: 2,
      
      /// 错误时调用栈方法数量
      /// 发生错误时显示更多的调用链信息
      errorMethodCount: 8,
      
      /// 每行最大字符数
      /// 超过此长度会自动换行
      lineLength: 120,
      
      /// 是否启用颜色
      /// 不同级别的日志显示不同颜色
      colors: true,
      
      /// 是否打印emoji
      /// 日志前会显示对应的emoji图标
      printEmojis: true,
    ),
  );

  /// 输出调试日志
  /// 
  /// 【参数】
  /// - message: 日志消息
  /// - error: 错误对象，可选
  /// - stackTrace: 堆栈跟踪，可选
  /// 
  /// 【日志级别】
  /// DEBUG - 调试信息
  /// 
  /// 【使用场景】
  /// - 开发调试时输出变量值
  /// - 跟踪代码执行流程
  /// - 临时调试信息
  /// 
  /// 【示例】
  /// ```dart
  /// // 输出变量值
  /// AppLogger.debug('用户ID: $userId');
  /// 
  /// // 输出对象信息
  /// AppLogger.debug('用户信息: ${user.toJson()}');
  /// 
  /// // 跟踪执行流程
  /// AppLogger.debug('进入登录方法');
  /// ```
  static void debug(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message, error: error, stackTrace: stackTrace);
  }

  /// 输出信息日志
  /// 
  /// 【参数】
  /// - message: 日志消息
  /// - error: 错误对象，可选
  /// - stackTrace: 堆栈跟踪，可选
  /// 
  /// 【日志级别】
  /// INFO - 重要信息
  /// 
  /// 【使用场景】
  /// - 记录应用运行状态
  /// - 记录用户操作
  /// - 记录重要事件
  /// 
  /// 【示例】
  /// ```dart
  /// // 记录应用状态
  /// AppLogger.info('应用启动完成');
  /// 
  /// // 记录用户操作
  /// AppLogger.info('用户登录成功: $username');
  /// 
  /// // 记录重要事件
  /// AppLogger.info('数据同步完成');
  /// ```
  static void info(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message, error: error, stackTrace: stackTrace);
  }

  /// 输出警告日志
  /// 
  /// 【参数】
  /// - message: 日志消息
  /// - error: 错误对象，可选
  /// - stackTrace: 堆栈跟踪，可选
  /// 
  /// 【日志级别】
  /// WARNING - 警告信息
  /// 
  /// 【使用场景】
  /// - 记录潜在问题
  /// - 记录非预期情况
  /// - 记录需要关注的事件
  /// 
  /// 【示例】
  /// ```dart
  /// // 记录潜在问题
  /// AppLogger.warning('网络连接不稳定');
  /// 
  /// // 记录非预期情况
  /// AppLogger.warning('用户尝试访问未授权资源');
  /// 
  /// // 记录需要关注的事件
  /// AppLogger.warning('缓存数据已过期');
  /// ```
  static void warning(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message, error: error, stackTrace: stackTrace);
  }

  /// 输出错误日志
  /// 
  /// 【参数】
  /// - message: 日志消息
  /// - error: 错误对象，可选
  /// - stackTrace: 堆栈跟踪，可选
  /// 
  /// 【日志级别】
  /// ERROR - 错误信息
  /// 
  /// 【使用场景】
  /// - 记录错误信息
  /// - 记录异常情况
  /// - 记录失败的操作
  /// 
  /// 【示例】
  /// ```dart
  /// // 记录网络错误
  /// try {
  ///   await apiService.get('/data');
  /// } catch (e, stackTrace) {
  ///   AppLogger.error('请求失败', e, stackTrace);
  /// }
  /// 
  /// // 记录操作失败
  /// AppLogger.error('保存数据失败: ${e.toString()}');
  /// ```
  static void error(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  /// 输出致命错误日志
  /// 
  /// 【参数】
  /// - message: 日志消息
  /// - error: 错误对象，可选
  /// - stackTrace: 堆栈跟踪，可选
  /// 
  /// 【日志级别】
  /// FATAL - 致命错误
  /// 
  /// 【使用场景】
  /// - 记录导致应用崩溃的错误
  /// - 记录无法恢复的错误
  /// - 记录需要立即处理的错误
  /// 
  /// 【示例】
  /// ```dart
  /// // 记录致命错误
  /// try {
  ///   // 关键操作
  /// } catch (e, stackTrace) {
  ///   AppLogger.fatal('关键错误，应用即将退出', e, stackTrace);
  /// }
  /// ```
  static void fatal(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.f(message, error: error, stackTrace: stackTrace);
  }

  /// 输出跟踪日志
  /// 
  /// 【参数】
  /// - message: 日志消息
  /// - error: 错误对象，可选
  /// - stackTrace: 堆栈跟踪，可选
  /// 
  /// 【日志级别】
  /// TRACE - 跟踪信息
  /// 
  /// 【使用场景】
  /// - 详细跟踪代码执行流程
  /// - 性能分析
  /// - 深度调试
  /// 
  /// 【示例】
  /// ```dart
  /// AppLogger.trace('方法开始执行');
  /// // ... 代码执行
  /// AppLogger.trace('方法执行完成');
  /// ```
  static void trace(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.t(message, error: error, stackTrace: stackTrace);
  }

  /// 输出带时间戳的日志
  /// 
  /// 【参数】
  /// - message: 日志消息
  /// - level: 日志级别，默认为info
  /// 
  /// 【使用场景】
  /// 需要记录精确时间的事件
  /// 
  /// 【示例】
  /// ```dart
  /// AppLogger.withTimestamp('请求开始');
  /// // 输出: [2024-01-01 12:00:00.000] 请求开始
  /// ```
  static void withTimestamp(dynamic message, {String level = 'info'}) {
    final timestamp = DateTime.now().toString();
    final formattedMessage = '[$timestamp] $message';
    
    switch (level.toLowerCase()) {
      case 'debug':
        debug(formattedMessage);
        break;
      case 'warning':
        warning(formattedMessage);
        break;
      case 'error':
        error(formattedMessage);
        break;
      case 'fatal':
        fatal(formattedMessage);
        break;
      default:
        info(formattedMessage);
    }
  }

  /// 输出分隔线
  /// 
  /// 【参数】
  /// - title: 分隔线标题，可选
  /// 
  /// 【使用场景】
  /// 在日志中添加视觉分隔，便于区分不同模块的日志
  /// 
  /// 【示例】
  /// ```dart
  /// AppLogger.separator('用户模块');
  /// // 输出: ========== 用户模块 ==========
  /// ```
  static void separator([String? title]) {
    final line = '═' * 40;
    if (title != null) {
      debug('$line $title $line');
    } else {
      debug(line);
    }
  }
}
