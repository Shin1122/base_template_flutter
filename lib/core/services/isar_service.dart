// Isar数据库服务类
// 
// 【文件作用】
// 提供Isar数据库的单例实例
// 负责数据库的初始化、打开和关闭
// 
// 【使用场景】
// - 存储结构化数据（用户信息、设置等）
// - 需要复杂查询的数据
// - 离线数据存储
// - 大量数据的本地缓存
// 
// 【设计理念】
// - 单例模式确保全局只有一个数据库实例
// - 懒加载优化启动性能
// - 自动管理数据库生命周期
// 
// 【注意事项】
// - 需要先运行 build_runner 生成代码
// - 数据模型需要使用 @collection 注解
// - 数据库文件存储在应用文档目录
// 
// 【使用示例】
// ```dart
// // 初始化（在main.dart中调用）
// final isar = await IsarService.instance;
// 
// // 写入数据
// await isar.writeTxn(() async {
//   await isar.userModels.put(user);
// });
// 
// // 查询数据
// final users = await isar.userModels.where().findAll();
// 
// // 删除数据
// await isar.writeTxn(() async {
//   await isar.userModels.delete(id);
// });
// ```
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../../data/models/user_model.dart';
import '../../data/models/app_setting_model.dart';
import '../../data/models/message_model.dart';
import '../../data/models/feedback_model.dart';

/// Isar数据库服务类
/// 
/// 封装Isar数据库，提供统一的数据库访问接口
class IsarService {
  /// 私有构造函数，配合工厂构造函数实现单例
  IsarService._internal();

  /// 单例实例
  /// 
  /// 使用工厂构造函数返回同一个实例
  /// 确保全局只有一个IsarService对象
  static final IsarService _instance = IsarService._internal();
  
  /// 工厂构造函数
  /// 
  /// 每次调用都返回同一个实例
  factory IsarService() => _instance;

  /// Isar数据库实例
  /// 
  /// 延迟初始化，首次访问时创建
  static Isar? _isar;

  /// 获取Isar实例（懒加载）
  /// 
  /// 【返回值】
  /// 返回Isar数据库实例
  /// 
  /// 【说明】
  /// - 首次调用时会初始化数据库
  /// - 后续调用直接返回已创建的实例
  /// - 异步方法，需要await
  /// 
  /// 【使用场景】
  /// 在需要访问数据库时调用
  /// 
  /// 【示例】
  /// ```dart
  /// // 获取数据库实例
  /// final isar = await IsarService.instance;
  /// 
  /// // 使用数据库
  /// final users = await isar.userModels.where().findAll();
  /// ```
  static Future<Isar> get instance async {
    if (_isar != null) return _isar!;
    _isar = await _initIsar();
    return _isar!;
  }

  /// 初始化Isar数据库
  /// 
  /// 【内部方法】
  /// 由instance属性自动调用
  /// 
  /// 【初始化流程】
  /// 1. 获取应用文档目录
  /// 2. 打开/创建数据库文件
  /// 3. 注册所有数据模型
  /// 
  /// 【配置说明】
  /// - schemas: 所有数据模型的Schema
  /// - directory: 数据库文件存储目录
  /// - inspector: 开发模式下启用数据库查看器
  /// 
  /// 【注意事项】
  /// - 添加新模型后需要更新schemas列表
  /// - inspector仅用于开发环境
  static Future<Isar> _initIsar() async {
    /// 获取应用文档目录
    /// 
    /// 【路径说明】
    /// - iOS: NSDocumentDirectory
    /// - Android: Context.filesDir
    /// - 数据库文件存储在此目录下
    final dir = await getApplicationDocumentsDirectory();
    
    /// 打开Isar数据库
    /// 
    /// 【参数说明】
    /// - schemas: 数据模型Schema列表
    ///   添加新模型后需要在此注册
    /// - directory: 数据库文件目录
    /// - inspector: 是否启用数据库查看器
    ///   仅在开发环境启用，生产环境应关闭
    return await Isar.open(
      [
        /// 用户模型
        /// 存储用户基本信息
        UserModelSchema,
        
        /// 应用设置模型
        /// 存储应用配置信息
        AppSettingModelSchema,
        
        /// 消息模型
        /// 存储系统消息、通知消息等
        MessageModelSchema,
        
        /// 反馈模型
        /// 存储用户反馈和问题上报
        FeedbackModelSchema,
        
        /// 添加新模型时，在此添加对应的Schema
        /// 例如：NewModelSchema,
      ],
      directory: dir.path,
      
      /// 数据库查看器
      /// 
      /// 【说明】
      /// - true: 可通过Isar Inspector查看数据
      /// - false: 禁用查看器，提升性能
      /// 
      /// 【建议】
      /// 开发环境设为true，生产环境设为false
      inspector: true,
    );
  }

  /// 关闭数据库连接
  /// 
  /// 【调用时机】
  /// - 应用退出时
  /// - 需要重新初始化数据库时
  /// 
  /// 【说明】
  /// - 关闭后会清空实例缓存
  /// - 下次访问会重新初始化
  /// 
  /// 【示例】
  /// ```dart
  /// // 应用退出时关闭
  /// await IsarService.close();
  /// ```
  static Future<void> close() async {
    await _isar?.close();
    _isar = null;
  }

  /// 清空所有数据
  /// 
  /// 【警告】
  /// 此操作会删除数据库中所有数据，请谨慎使用
  /// 
  /// 【使用场景】
  /// - 用户退出登录时清理数据
  /// - 开发测试时重置数据
  /// 
  /// 【示例】
  /// ```dart
  /// await IsarService.clear();
  /// ```
  static Future<void> clear() async {
    final isar = await instance;
    await isar.writeTxn(() async {
      await isar.clear();
    });
  }

  /// 检查数据库是否已初始化
  /// 
  /// 【返回值】
  /// - true: 数据库已初始化
  /// - false: 数据库未初始化
  /// 
  /// 【使用场景】
  /// 在需要判断数据库状态时使用
  static bool get isInitialized => _isar != null;

  /// 获取数据库大小
  /// 
  /// 【返回值】
  /// 返回数据库文件大小（字节）
  /// 
  /// 【使用场景】
  /// 监控数据库占用空间
  static Future<int> getDatabaseSize() async {
    final isar = await instance;
    return await isar.getSize();
  }
}
