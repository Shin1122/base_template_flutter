/// 应用设置数据仓库
/// 
/// 【文件作用】
/// 封装应用设置相关的数据库操作
/// 管理主题、语言、通知等设置项
/// 
/// 【设计理念】
/// - Repository模式，隔离数据访问层
/// - 单例模式，确保设置唯一性
/// - 提供便捷的设置修改方法
/// 
/// 【使用场景】
/// - 主题切换
/// - 语言设置
/// - 首次启动判断
/// - 通知管理
/// 
/// 【注意事项】
/// - 所有操作都是异步的
/// - 修改设置后会自动保存
/// - 建议在Controller中调用
/// 
/// 【使用示例】
/// ```dart
/// // 在Controller中使用
/// class SettingsController extends GetxController {
///   final SettingsRepository _settingsRepository = SettingsRepository();
///   
///   Future<void> toggleDarkMode() async {
///     final settings = await _settingsRepository.getSettings();
///     await _settingsRepository.setDarkMode(!(settings?.isDarkMode ?? false));
///   }
/// }
/// ```
import 'package:isar/isar.dart';
import '../models/app_setting_model.dart';
import '../../core/services/isar_service.dart';

/// 应用设置数据仓库类
/// 
/// 封装所有设置相关的数据库操作
class SettingsRepository {
  /// 获取Isar实例
  /// 
  /// 【说明】
  /// - 异步获取，确保数据库已初始化
  /// - 使用getter延迟加载
  /// - 每次操作都会获取最新实例
  Future<Isar> get _isar async => await IsarService.instance;

  /// 获取应用设置
  /// 
  /// 【返回值】
  /// 返回设置对象，如果不存在返回null
  /// 
  /// 【说明】
  /// - 首次调用可能返回null
  /// - 建议使用 ?? AppSettingModel.defaults() 提供默认值
  /// 
  /// 【示例】
  /// ```dart
  /// final settings = await _settingsRepository.getSettings();
  /// final isDarkMode = settings?.isDarkMode ?? false;
  /// ```
  Future<AppSettingModel?> getSettings() async {
    final isar = await _isar;
    /// 获取第一条设置记录
    final settings = await isar.appSettingModels.where().findFirst();
    return settings;
  }

  /// 保存应用设置
  /// 
  /// 【参数】
  /// - settings: 要保存的设置对象
  /// 
  /// 【返回值】
  /// 返回保存后的设置ID
  /// 
  /// 【说明】
  /// - 新设置：创建记录
  /// - 已有设置：更新记录
  /// 
  /// 【示例】
  /// ```dart
  /// final settings = await _settingsRepository.getSettings() ?? AppSettingModel.defaults();
  /// settings.isDarkMode = true;
  /// await _settingsRepository.saveSettings(settings);
  /// ```
  Future<int> saveSettings(AppSettingModel settings) async {
    final isar = await _isar;
    /// 在事务中执行写操作
    return await isar.writeTxn(() => isar.appSettingModels.put(settings));
  }

  /// 设置暗色模式
  /// 
  /// 【参数】
  /// - isDarkMode: 是否启用暗色模式
  /// 
  /// 【功能】
  /// - 更新暗色模式设置
  /// - 自动保存到数据库
  /// 
  /// 【使用场景】
  /// - 主题切换
  /// - 跟随系统设置
  /// 
  /// 【示例】
  /// ```dart
  /// // 切换主题
  /// await _settingsRepository.setDarkMode(true);
  /// Get.changeTheme(AppTheme.darkTheme);
  /// ```
  Future<void> setDarkMode(bool isDarkMode) async {
    final settings = await getSettings() ?? AppSettingModel.defaults();
    settings.isDarkMode = isDarkMode;
    await saveSettings(settings);
  }

  /// 设置语言
  /// 
  /// 【参数】
  /// - language: 语言代码（如 'zh', 'en'）
  /// 
  /// 【功能】
  /// - 更新语言设置
  /// - 自动保存到数据库
  /// 
  /// 【使用场景】
  /// - 多语言切换
  /// - 国际化
  /// 
  /// 【示例】
  /// ```dart
  /// // 切换到英文
  /// await _settingsRepository.setLanguage('en');
  /// Get.updateLocale(Locale('en', 'US'));
  /// ```
  Future<void> setLanguage(String language) async {
    final settings = await getSettings() ?? AppSettingModel.defaults();
    settings.language = language;
    await saveSettings(settings);
  }

  /// 设置首次启动标记
  /// 
  /// 【参数】
  /// - isFirstLaunch: 是否首次启动
  /// 
  /// 【功能】
  /// - 更新首次启动标记
  /// - 自动保存到数据库
  /// 
  /// 【使用场景】
  /// - 完成引导页后设为false
  /// - 重置应用时设为true
  /// 
  /// 【示例】
  /// ```dart
  /// // 引导页完成后
  /// await _settingsRepository.setFirstLaunch(false);
  /// Get.offAllNamed(Routes.home);
  /// ```
  Future<void> setFirstLaunch(bool isFirstLaunch) async {
    final settings = await getSettings() ?? AppSettingModel.defaults();
    settings.isFirstLaunch = isFirstLaunch;
    await saveSettings(settings);
  }

  /// 设置通知开关
  /// 
  /// 【参数】
  /// - enabled: 是否启用通知
  /// 
  /// 【功能】
  /// - 更新通知设置
  /// - 自动保存到数据库
  /// 
  /// 【使用场景】
  /// - 通知权限管理
  /// - 用户偏好设置
  /// 
  /// 【注意事项】
  /// 还需要请求系统通知权限
  /// 
  /// 【示例】
  /// ```dart
  /// // 关闭通知
  /// await _settingsRepository.setNotificationEnabled(false);
  /// ```
  Future<void> setNotificationEnabled(bool enabled) async {
    final settings = await getSettings() ?? AppSettingModel.defaults();
    settings.isNotificationEnabled = enabled;
    await saveSettings(settings);
  }

  /// 更新最后同步时间
  /// 
  /// 【功能】
  /// - 记录数据同步时间
  /// - 用于判断是否需要同步
  /// 
  /// 【使用场景】
  /// - 数据同步完成
  /// - 定时同步任务
  /// 
  /// 【示例】
  /// ```dart
  /// // 同步完成后更新时间
  /// await syncData();
  /// await _settingsRepository.updateLastSyncTime();
  /// ```
  Future<void> updateLastSyncTime() async {
    final settings = await getSettings() ?? AppSettingModel.defaults();
    settings.lastSyncTime = DateTime.now();
    await saveSettings(settings);
  }

  /// 更新最后登录时间
  /// 
  /// 【功能】
  /// - 记录用户登录时间
  /// - 用于安全验证和统计
  /// 
  /// 【使用场景】
  /// - 用户登录成功
  /// - 自动登录
  /// 
  /// 【示例】
  /// ```dart
  /// // 登录成功后更新
  /// await login(username, password);
  /// await _settingsRepository.updateLastLoginTime();
  /// ```
  Future<void> updateLastLoginTime() async {
    final settings = await getSettings() ?? AppSettingModel.defaults();
    settings.lastLoginTime = DateTime.now().toIso8601String();
    await saveSettings(settings);
  }

  /// 检查是否首次启动
  /// 
  /// 【返回值】
  /// - true: 首次启动
  /// - false: 非首次启动
  /// 
  /// 【使用场景】
  /// 启动时判断是否显示引导页
  /// 
  /// 【示例】
  /// ```dart
  /// if (await _settingsRepository.isFirstLaunch()) {
  ///   Get.toNamed(Routes.onboarding);
  /// } else {
  ///   Get.toNamed(Routes.home);
  /// }
  /// ```
  Future<bool> isFirstLaunch() async {
    final settings = await getSettings();
    return settings?.isFirstLaunch ?? true;
  }

  /// 检查是否启用暗色模式
  /// 
  /// 【返回值】
  /// - true: 暗色模式
  /// - false: 亮色模式
  /// 
  /// 【使用场景】
  /// 初始化主题时使用
  Future<bool> isDarkMode() async {
    final settings = await getSettings();
    return settings?.isDarkMode ?? false;
  }

  /// 获取当前语言
  /// 
  /// 【返回值】
  /// 返回当前语言代码，默认为'zh'
  /// 
  /// 【使用场景】
  /// 初始化语言时使用
  Future<String> getCurrentLanguage() async {
    final settings = await getSettings();
    return settings?.language ?? 'zh';
  }

  /// 重置所有设置
  /// 
  /// 【功能】
  /// 将所有设置恢复为默认值
  /// 
  /// 【警告】
  /// 此操作会清除所有用户偏好设置
  /// 
  /// 【使用场景】
  /// - 退出登录
  /// - 重置应用
  Future<void> resetSettings() async {
    final defaultSettings = AppSettingModel.defaults();
    await saveSettings(defaultSettings);
  }

  /// 获取或创建设置
  /// 
  /// 【返回值】
  /// 返回设置对象，如果不存在则创建默认设置
  /// 
  /// 【使用场景】
  /// 确保设置对象存在
  Future<AppSettingModel> getOrCreateSettings() async {
    var settings = await getSettings();
    if (settings == null) {
      settings = AppSettingModel.defaults();
      await saveSettings(settings);
    }
    return settings;
  }
}
