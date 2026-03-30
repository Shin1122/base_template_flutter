// ignore: dangling_library_doc_comments
/// 存储服务类
/// 
/// 【文件作用】
/// 基于GetStorage封装的本地存储服务
/// 提供简单的键值对存储功能
/// 
/// 【使用场景】
/// - 存储用户偏好设置
/// - 缓存临时数据
/// - 保存登录状态
/// - 存储小型配置信息
/// 
/// 【设计理念】
/// 使用单例模式确保全局只有一个存储实例
/// 提供静态方法简化调用
/// 
/// 【注意事项】
/// - 不适合存储大量数据，大数据请使用Isar
/// - 存储的数据会在应用卸载时清除
/// - 敏感数据请使用flutter_secure_storage
/// 
/// 【使用示例】
/// ```dart
/// // 初始化（在main.dart中调用）
/// await StorageService.init();
/// 
/// // 保存数据
/// await StorageService.write('key', 'value');
/// 
/// // 读取数据
/// String? value = StorageService.read<String>('key');
/// 
/// // 删除数据
/// await StorageService.remove('key');
/// ```
import 'package:get_storage/get_storage.dart';

/// 存储服务类
/// 
/// 封装GetStorage，提供统一的本地存储接口
class StorageService {
  /// 私有构造函数，配合工厂构造函数实现单例
  StorageService._internal();

  /// 单例实例
  /// 
  /// 使用工厂构造函数返回同一个实例
  /// 确保全局只有一个StorageService对象
  static final StorageService _instance = StorageService._internal();
  
  /// 工厂构造函数
  /// 
  /// 每次调用都返回同一个实例
  factory StorageService() => _instance;

  /// GetStorage实例
  /// 
  /// 延迟初始化，在init()方法中创建
  static GetStorage? _storage;

  /// 初始化存储
  /// 
  /// 【调用时机】
  /// 必须在main.dart的runApp之前调用
  /// 
  /// 【作用】
  /// - 初始化GetStorage
  /// - 创建存储实例
  /// 
  /// 【示例】
  /// ```dart
  /// void main() async {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///   await StorageService.init();
  ///   runApp(MyApp());
  /// }
  /// ```
  static Future<void> init() async {
    await GetStorage.init();
    _storage = GetStorage();
  }

  /// 获取存储实例
  /// 
  /// 【返回值】
  /// 返回GetStorage实例
  /// 
  /// 【说明】
  /// 如果实例不存在会自动创建
  /// 建议使用静态方法而非直接访问此属性
  static GetStorage get storage {
    _storage ??= GetStorage();
    return _storage!;
  }

  /// 保存数据
  /// 
  /// 【参数】
  /// - key: 存储的键名
  /// - value: 存储的值，支持基本类型和可序列化对象
  /// 
  /// 【返回值】
  /// 返回Future<void>，表示异步操作完成
  /// 
  /// 【示例】
  /// ```dart
  /// // 保存字符串
  /// await StorageService.write('username', 'John');
  /// 
  /// // 保存数字
  /// await StorageService.write('age', 25);
  /// 
  /// // 保存布尔值
  /// await StorageService.write('isDarkMode', true);
  /// 
  /// // 保存Map
  /// await StorageService.write('user', {'name': 'John', 'age': 25});
  /// ```
  static Future<void> write(String key, dynamic value) async {
    await storage.write(key, value);
  }

  /// 读取数据
  /// 
  /// 【参数】
  /// - key: 存储的键名
  /// 
  /// 【返回值】
  /// 返回存储的值，如果不存在则返回null
  /// 支持泛型指定返回类型
  /// 
  /// 【示例】
  /// ```dart
  /// // 读取字符串
  /// String? name = StorageService.read<String>('username');
  /// 
  /// // 读取数字
  /// int? age = StorageService.read<int>('age');
  /// 
  /// // 读取布尔值
  /// bool? isDark = StorageService.read<bool>('isDarkMode');
  /// 
  /// // 读取Map
  /// Map<String, dynamic>? user = StorageService.read<Map<String, dynamic>>('user');
  /// ```
  static T? read<T>(String key) {
    return storage.read<T>(key);
  }

  /// 删除数据
  /// 
  /// 【参数】
  /// - key: 要删除的键名
  /// 
  /// 【返回值】
  /// 返回Future<void>，表示异步操作完成
  /// 
  /// 【说明】
  /// 如果key不存在，不会抛出异常
  /// 
  /// 【示例】
  /// ```dart
  /// await StorageService.remove('username');
  /// ```
  static Future<void> remove(String key) async {
    await storage.remove(key);
  }

  /// 清空所有数据
  /// 
  /// 【返回值】
  /// 返回Future<void>，表示异步操作完成
  /// 
  /// 【警告】
  /// 此操作会删除所有存储的数据，请谨慎使用
  /// 通常用于用户退出登录时清理数据
  /// 
  /// 【示例】
  /// ```dart
  /// // 用户退出登录时清空数据
  /// await StorageService.clear();
  /// ```
  static Future<void> clear() async {
    await storage.erase();
  }

  /// 检查key是否存在
  /// 
  /// 【参数】
  /// - key: 要检查的键名
  /// 
  /// 【返回值】
  /// - true: key存在且有值
  /// - false: key不存在或值为null
  /// 
  /// 【示例】
  /// ```dart
  /// if (StorageService.hasData('token')) {
  ///   // 已登录
  /// } else {
  ///   // 未登录
  /// }
  /// ```
  static bool hasData(String key) {
    return storage.hasData(key);
  }

  /// 监听数据变化
  /// 
  /// 【参数】
  /// - key: 要监听的键名
  /// 
  /// 【返回值】
  /// 返回Stream，可以监听数据变化
  /// 
  /// 【示例】
  /// ```dart
  /// StorageService.storage.listenKey('isDarkMode', (value) {
  ///   print('主题模式变化: $value');
  /// });
  /// ```
  /// 
  /// 【说明】
  /// 需要通过storage属性访问listenKey方法
  static void listenKey<T>(String key, void Function(T?) callback) {
    storage.listenKey(key, (value) => callback(value as T?));
  }
}
