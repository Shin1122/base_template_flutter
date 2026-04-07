// 应用设置数据模型
// 
// 【文件作用】
// 定义应用配置信息的数据库模型
// 使用Isar数据库进行本地持久化存储
// 
// 【使用场景】
// - 存储主题设置
// - 保存语言偏好
// - 记录首次启动状态
// - 管理通知设置
// 
// 【设计理念】
// - 单例模式，应用中只有一份设置
// - 支持运行时动态修改
// - 自动持久化存储
// 
// 【注意事项】
// - 修改字段后需要重新运行 build_runner
// - 命令: flutter pub run build_runner build
// - 不要手动修改 .g.dart 文件
// 
// 【使用示例】
// ```dart
// // 获取设置
// final settings = await settingsRepository.getSettings();
// 
// // 修改设置
// await settingsRepository.setDarkMode(true);
// ```
import 'package:isar_community/isar.dart';

/// 自动生成的代码文件
/// 
/// 【说明】
/// 此part声明告诉Dart编译器
/// app_setting_model.g.dart文件包含此类的部分实现
/// 该文件由build_runner自动生成
part 'app_setting_model.g.dart';

/// 应用设置数据模型类
/// 
/// 【装饰器说明】
/// @Collection() - 标记此类为Isar数据表
/// 
/// 【设计模式】
/// 采用单例模式，整个应用只维护一份设置
/// 通过Repository层确保数据的唯一性
@Collection()
class AppSettingModel {
  /// 默认构造函数
  /// 
  /// 【说明】
  /// Isar需要一个未命名的构造函数
  AppSettingModel();

  /// 主键ID
  /// 
  /// 【说明】
  /// 由于设置只有一份，通常使用固定ID
  /// 建议使用0作为设置记录的ID
  /// 
  /// 【类型】
  /// Id 是 int 的别名
  Id id = Isar.autoIncrement;

  /// 是否启用暗色模式
  /// 
  /// 【说明】
  /// - 默认值为false（亮色模式）
  /// - 控制应用整体主题
  /// - 与ThemeController配合使用
  /// 
  /// 【使用场景】
  /// - 主题切换
  /// - 护眼模式
  /// 
  /// 【示例】
  /// ```dart
  /// // 切换主题
  /// settings.isDarkMode = !settings.isDarkMode;
  /// await settingsRepository.saveSettings(settings);
  /// Get.changeTheme(settings.isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme);
  /// ```
  bool isDarkMode = false;

  /// 应用语言
  /// 
  /// 【说明】
  /// - 默认值为'zh'（中文）
  /// - 使用语言代码表示
  /// - 支持动态切换
  /// 
  /// 【常用语言代码】
  /// - 'zh': 中文
  /// - 'en': 英文
  /// - 'ja': 日文
  /// - 'ko': 韩文
  /// 
  /// 【使用场景】
  /// - 多语言支持
  /// - 国际化
  String language = 'zh';

  /// 是否首次启动
  /// 
  /// 【说明】
  /// - 默认值为true
  /// - 用于判断是否显示引导页
  /// - 首次启动后设为false
  /// 
  /// 【使用场景】
  /// - 显示引导页
  /// - 显示新手教程
  /// - 初始化引导操作
  /// 
  /// 【示例】
  /// ```dart
  /// // 启动时判断
  /// if (settings.isFirstLaunch) {
  ///   Get.toNamed(Routes.onboarding);
  /// } else {
  ///   Get.toNamed(Routes.home);
  /// }
  /// ```
  bool isFirstLaunch = true;

  /// 是否启用通知
  /// 
  /// 【说明】
  /// - 默认值为true
  /// - 控制应用推送通知
  /// - 需要系统权限配合
  /// 
  /// 【使用场景】
  /// - 消息推送
  /// - 系统通知
  /// - 提醒功能
  bool isNotificationEnabled = true;

  /// 最后同步时间
  /// 
  /// 【说明】
  /// - 可选字段
  /// - 记录数据最后同步时间
  /// - 用于增量同步判断
  /// 
  /// 【使用场景】
  /// - 数据同步
  /// - 缓存管理
  /// - 离线数据更新
  DateTime? lastSyncTime;

  /// 最后登录时间
  /// 
  /// 【说明】
  /// - 可选字段
  /// - 存储为ISO8601格式字符串
  /// - 用于安全验证和统计
  /// 
  /// 【使用场景】
  /// - 登录验证
  /// - 活跃度统计
  /// - 安全审计
  String? lastLoginTime;

  /// 检查是否需要同步
  /// 
  /// 【参数】
  /// - interval: 同步间隔，默认为1小时
  /// 
  /// 【返回值】
  /// - true: 需要同步
  /// - false: 不需要同步
  /// 
  /// 【使用场景】
  /// 判断是否需要执行数据同步
  bool needsSync({Duration interval = const Duration(hours: 1)}) {
    if (lastSyncTime == null) return true;
    return DateTime.now().difference(lastSyncTime!) > interval;
  }

  /// 获取最后登录时间的DateTime对象
  /// 
  /// 【返回值】
  /// 返回DateTime对象，如果未登录返回null
  DateTime? get lastLoginDateTime {
    if (lastLoginTime == null) return null;
    return DateTime.tryParse(lastLoginTime!);
  }

  /// 距离上次登录的时间
  /// 
  /// 【返回值】
  /// 返回时间差，如果未登录返回null
  /// 
  /// 【说明】
  /// 使用@ignore注解，因为Isar不支持Duration类型
  @ignore
  Duration? get timeSinceLastLogin {
    final loginTime = lastLoginDateTime;
    if (loginTime == null) return null;
    return DateTime.now().difference(loginTime);
  }

  /// 转换为Map
  /// 
  /// 【返回值】
  /// 返回包含设置的Map
  /// 
  /// 【使用场景】
  /// - JSON序列化
  /// - 数据传输
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'isDarkMode': isDarkMode,
      'language': language,
      'isFirstLaunch': isFirstLaunch,
      'isNotificationEnabled': isNotificationEnabled,
      'lastSyncTime': lastSyncTime?.toIso8601String(),
      'lastLoginTime': lastLoginTime,
    };
  }

  /// 从Map创建对象
  /// 
  /// 【参数】
  /// - map: 包含设置的Map
  /// 
  /// 【返回值】
  /// 返回AppSettingModel实例
  /// 
  /// 【使用场景】
  /// - JSON反序列化
  /// - 数据接收
  factory AppSettingModel.fromMap(Map<String, dynamic> map) {
    return AppSettingModel.defaults()
      ..id = map['id'] ?? Isar.autoIncrement
      ..isDarkMode = map['isDarkMode'] ?? false
      ..language = map['language'] ?? 'zh'
      ..isFirstLaunch = map['isFirstLaunch'] ?? true
      ..isNotificationEnabled = map['isNotificationEnabled'] ?? true
      ..lastSyncTime = map['lastSyncTime'] != null 
          ? DateTime.parse(map['lastSyncTime']) 
          : null
      ..lastLoginTime = map['lastLoginTime'];
  }

  /// 创建默认设置
  /// 
  /// 【返回值】
  /// 返回带有默认值的设置实例
  /// 
  /// 【使用场景】
  /// 首次启动时创建默认设置
  factory AppSettingModel.defaults() {
    return AppSettingModel()
      ..id = 0  // 使用固定ID
      ..isDarkMode = false
      ..language = 'zh'
      ..isFirstLaunch = true
      ..isNotificationEnabled = true;
  }
}
