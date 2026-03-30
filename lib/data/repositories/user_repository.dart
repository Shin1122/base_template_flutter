/// 用户数据仓库
/// 
/// 【文件作用】
/// 封装用户相关的数据库操作
/// 提供增删改查等CRUD方法
/// 
/// 【设计理念】
/// - Repository模式，隔离数据访问层
/// - 封装Isar数据库操作细节
/// - 提供统一的接口给业务层使用
/// 
/// 【使用场景】
/// - 用户注册/登录
/// - 用户信息管理
/// - VIP状态管理
/// 
/// 【注意事项】
/// - 所有数据库操作都是异步的
/// - 写操作需要在事务中执行
/// - 建议在Controller中调用
/// 
/// 【使用示例】
/// ```dart
/// // 在Controller中使用
/// class UserController extends GetxController {
///   final UserRepository _userRepository = UserRepository();
///   
///   Future<void> loadUser(int id) async {
///     final user = await _userRepository.getUser(id);
///     // 处理用户数据
///   }
/// }
/// ```
import 'package:isar/isar.dart';
import '../models/user_model.dart';
import '../../core/services/isar_service.dart';

/// 用户数据仓库类
/// 
/// 封装所有用户相关的数据库操作
class UserRepository {
  /// 获取Isar实例
  /// 
  /// 【说明】
  /// - 异步获取，确保数据库已初始化
  /// - 使用getter延迟加载
  /// - 每次操作都会获取最新实例
  Future<Isar> get _isar async => await IsarService.instance;

  /// 保存用户信息
  /// 
  /// 【参数】
  /// - user: 要保存的用户对象
  /// 
  /// 【返回值】
  /// 返回保存后的用户ID
  /// 
  /// 【功能】
  /// - 新用户：创建记录
  /// - 已有用户：更新记录
  /// - 自动更新updatedAt字段
  /// 
  /// 【示例】
  /// ```dart
  /// // 创建新用户
  /// final user = UserModel()
  ///   ..username = 'john'
  ///   ..email = 'john@example.com';
  /// final id = await _userRepository.saveUser(user);
  /// 
  /// // 更新用户
  /// user.avatar = 'https://example.com/avatar.jpg';
  /// await _userRepository.saveUser(user);
  /// ```
  Future<int> saveUser(UserModel user) async {
    final isar = await _isar;
    /// 自动更新修改时间
    user.updatedAt = DateTime.now();
    /// 在事务中执行写操作
    return await isar.writeTxn(() => isar.userModels.put(user));
  }

  /// 根据ID获取用户
  /// 
  /// 【参数】
  /// - id: 用户ID
  /// 
  /// 【返回值】
  /// 返回用户对象，如果不存在返回null
  /// 
  /// 【示例】
  /// ```dart
  /// final user = await _userRepository.getUser(1);
  /// if (user != null) {
  ///   print('用户名: ${user.username}');
  /// }
  /// ```
  Future<UserModel?> getUser(Id id) async {
    final isar = await _isar;
    return await isar.userModels.get(id);
  }

  /// 根据邮箱获取用户
  /// 
  /// 【参数】
  /// - email: 邮箱地址
  /// 
  /// 【返回值】
  /// 返回用户对象，如果不存在返回null
  /// 
  /// 【使用场景】
  /// - 邮箱登录
  /// - 检查邮箱是否已注册
  /// 
  /// 【示例】
  /// ```dart
  /// // 检查邮箱是否已注册
  /// final existingUser = await _userRepository.getUserByEmail(email);
  /// if (existingUser != null) {
  ///   context.showError('该邮箱已被注册');
  /// }
  /// ```
  Future<UserModel?> getUserByEmail(String email) async {
    final isar = await _isar;
    /// 使用filter进行条件查询
    return await isar.userModels.filter().emailEqualTo(email).findFirst();
  }

  /// 根据用户名获取用户
  /// 
  /// 【参数】
  /// - username: 用户名
  /// 
  /// 【返回值】
  /// 返回用户对象，如果不存在返回null
  /// 
  /// 【使用场景】
  /// - 用户名登录
  /// - 检查用户名是否已存在
  /// 
  /// 【示例】
  /// ```dart
  /// // 用户名登录
  /// final user = await _userRepository.getUserByUsername(username);
  /// if (user == null) {
  ///   context.showError('用户不存在');
  /// }
  /// ```
  Future<UserModel?> getUserByUsername(String username) async {
    final isar = await _isar;
    return await isar.userModels.filter().usernameEqualTo(username).findFirst();
  }

  /// 获取所有用户
  /// 
  /// 【返回值】
  /// 返回所有用户列表
  /// 
  /// 【使用场景】
  /// - 用户管理
  /// - 数据导出
  /// 
  /// 【注意事项】
  /// 数据量大时建议使用分页查询
  Future<List<UserModel>> getAllUsers() async {
    final isar = await _isar;
    return await isar.userModels.where().findAll();
  }

  /// 分页获取用户列表
  /// 
  /// 【参数】
  /// - offset: 偏移量（跳过的记录数）
  /// - limit: 每页数量
  /// 
  /// 【返回值】
  /// 返回指定范围的用户列表
  /// 
  /// 【示例】
  /// ```dart
  /// // 获取第2页数据（每页20条）
  /// final users = await _userRepository.getUsersPaged(offset: 20, limit: 20);
  /// ```
  Future<List<UserModel>> getUsersPaged({
    required int offset,
    required int limit,
  }) async {
    final isar = await _isar;
    return await isar.userModels.where()
        .offset(offset)
        .limit(limit)
        .findAll();
  }

  /// 获取用户总数
  /// 
  /// 【返回值】
  /// 返回用户总数
  Future<int> getUserCount() async {
    final isar = await _isar;
    return await isar.userModels.count();
  }

  /// 删除指定用户
  /// 
  /// 【参数】
  /// - id: 要删除的用户ID
  /// 
  /// 【返回值】
  /// - true: 删除成功
  /// - false: 删除失败（用户不存在）
  /// 
  /// 【示例】
  /// ```dart
  /// final success = await _userRepository.deleteUser(userId);
  /// if (success) {
  ///   context.showSuccess('删除成功');
  /// }
  /// ```
  Future<bool> deleteUser(Id id) async {
    final isar = await _isar;
    return await isar.writeTxn(() => isar.userModels.delete(id));
  }

  /// 删除所有用户
  /// 
  /// 【返回值】
  /// 返回删除的用户数量
  /// 
  /// 【警告】
  /// 此操作会删除所有用户数据，请谨慎使用
  /// 
  /// 【使用场景】
  /// - 退出登录时清理数据
  /// - 开发测试时重置数据
  Future<int> deleteAllUsers() async {
    final isar = await _isar;
    return await isar.writeTxn(() => isar.userModels.where().deleteAll());
  }

  /// 更新VIP状态
  /// 
  /// 【参数】
  /// - userId: 用户ID
  /// - isVip: VIP状态
  /// - expireTime: VIP过期时间（可选）
  /// 
  /// 【使用场景】
  /// - VIP开通
  /// - VIP续费
  /// - VIP过期处理
  /// 
  /// 【示例】
  /// ```dart
  /// // 开通年度VIP
  /// await _userRepository.updateVipStatus(
  ///   userId,
  ///   true,
  ///   expireTime: DateTime.now().add(Duration(days: 365)),
  /// );
  /// ```
  Future<void> updateVipStatus(
    Id userId, 
    bool isVip, {
    DateTime? expireTime,
  }) async {
    final user = await getUser(userId);
    if (user != null) {
      user.isVip = isVip;
      user.vipExpireTime = expireTime;
      await saveUser(user);
    }
  }

  /// 获取VIP用户列表
  /// 
  /// 【返回值】
  /// 返回所有VIP用户列表
  /// 
  /// 【使用场景】
  /// - VIP统计
  /// - VIP营销
  Future<List<UserModel>> getVipUsers() async {
    final isar = await _isar;
    return await isar.userModels.filter().isVipEqualTo(true).findAll();
  }

  /// 搜索用户
  /// 
  /// 【参数】
  /// - keyword: 搜索关键词
  /// 
  /// 【返回值】
  /// 返回匹配的用户列表
  /// 
  /// 【搜索范围】
  /// - 用户名
  /// - 邮箱
  /// - 手机号
  /// 
  /// 【示例】
  /// ```dart
  /// final users = await _userRepository.searchUsers('john');
  /// ```
  Future<List<UserModel>> searchUsers(String keyword) async {
    final isar = await _isar;
    return await isar.userModels.filter()
        .usernameContains(keyword)
        .or()
        .emailContains(keyword)
        .or()
        .phoneContains(keyword)
        .findAll();
  }

  /// 检查用户名是否存在
  /// 
  /// 【参数】
  /// - username: 用户名
  /// 
  /// 【返回值】
  /// - true: 用户名已存在
  /// - false: 用户名可用
  Future<bool> isUsernameExists(String username) async {
    final user = await getUserByUsername(username);
    return user != null;
  }

  /// 检查邮箱是否存在
  /// 
  /// 【参数】
  /// - email: 邮箱地址
  /// 
  /// 【返回值】
  /// - true: 邮箱已存在
  /// - false: 邮箱可用
  Future<bool> isEmailExists(String email) async {
    final user = await getUserByEmail(email);
    return user != null;
  }
}
