/// 用户数据模型
/// 
/// 【文件作用】
/// 定义用户信息的数据库模型
/// 使用Isar数据库进行本地持久化存储
/// 
/// 【使用场景】
/// - 存储用户登录信息
/// - 保存用户个人资料
/// - 管理VIP状态
/// 
/// 【设计理念】
/// - 使用Isar的@Collection注解定义数据表
/// - 支持索引和唯一约束
/// - 自动生成序列化代码
/// 
/// 【注意事项】
/// - 修改字段后需要重新运行 build_runner
/// - 命令: flutter pub run build_runner build
/// - 不要手动修改 .g.dart 文件
/// 
/// 【使用示例】
/// ```dart
/// // 创建用户
/// final user = UserModel()
///   ..username = 'john_doe'
///   ..email = 'john@example.com'
///   ..isVip = true;
/// 
/// // 保存用户
/// await userRepository.saveUser(user);
/// ```
import 'package:isar/isar.dart';

/// 自动生成的代码文件
/// 
/// 【说明】
/// 此part声明告诉Dart编译器
/// user_model.g.dart文件包含此类的部分实现
/// 该文件由build_runner自动生成
part 'user_model.g.dart';

/// 用户数据模型类
/// 
/// 【装饰器说明】
/// @Collection() - 标记此类为Isar数据表
/// 
/// 【表名】
/// 默认表名为类名转下划线格式: user_model
/// 可通过@Collection(ignore: {'property'})忽略某些属性
@Collection()
class UserModel {
  /// 默认构造函数
  /// 
  /// 【说明】
  /// Isar需要一个未命名的构造函数
  /// 初始化必填字段为空字符串
  UserModel();

  /// 主键ID
  /// 
  /// 【说明】
  /// - Isar.autoIncrement 表示自动递增
  /// - 每个表必须有一个Id类型的主键
  /// - 新建对象时不需要设置此值
  /// 
  /// 【类型】
  /// Id 是 int 的别名，但Isar会特殊处理
  Id id = Isar.autoIncrement;

  /// 用户名
  /// 
  /// 【装饰器说明】
  /// @Index(unique: true) - 创建唯一索引
  /// - 保证用户名全局唯一
  /// - 提高查询效率
  /// - 插入重复值会抛出异常
  /// 
  /// 【验证规则】
  /// - 必填字段
  /// - 建议长度: 3-20个字符
  /// - 只允许字母、数字、下划线
  /// 
  /// 【使用场景】
  /// - 用户登录
  /// - 个人主页展示
  /// - @提及功能
  @Index(unique: true)
  String username = '';

  /// 邮箱地址
  /// 
  /// 【说明】
  /// - 必填字段
  /// - 用于账号注册和找回密码
  /// - 建议添加邮箱格式验证
  /// 
  /// 【使用场景】
  /// - 用户注册
  /// - 找回密码
  /// - 接收通知
  String email = '';

  /// 头像URL
  /// 
  /// 【说明】
  /// - 可选字段
  /// - 存储头像图片的网络地址
  /// - 为空时显示默认头像
  /// 
  /// 【格式】
  /// 完整的URL地址，如: https://example.com/avatar.jpg
  String? avatar;

  /// 手机号
  /// 
  /// 【说明】
  /// - 可选字段
  /// - 用于手机号登录
  /// - 建议添加手机号格式验证
  /// 
  /// 【格式】
  /// 国际格式，如: +8613800138000
  String? phone;

  /// 是否为VIP用户
  /// 
  /// 【说明】
  /// - 默认值为false
  /// - 控制VIP功能的访问权限
  /// - 需配合vipExpireTime判断是否过期
  /// 
  /// 【使用场景】
  /// - 判断是否显示VIP标识
  /// - 控制VIP功能访问
  /// - 计算会员权益
  bool isVip = false;

  /// VIP过期时间
  /// 
  /// 【说明】
  /// - 可选字段
  /// - 非VIP用户此字段为null
  /// - 用于判断VIP是否过期
  /// 
  /// 【使用示例】
  /// ```dart
  /// // 判断VIP是否有效
  /// bool get isVipValid {
  ///   if (!isVip || vipExpireTime == null) return false;
  ///   return vipExpireTime!.isAfter(DateTime.now());
  /// }
  /// ```
  DateTime? vipExpireTime;

  /// 账号创建时间
  /// 
  /// 【说明】
  /// - 自动设置为当前时间
  /// - 用于统计用户注册时间
  /// - 不可修改
  DateTime createdAt = DateTime.now();

  /// 信息更新时间
  /// 
  /// 【说明】
  /// - 每次更新用户信息时设置
  /// - 用于数据同步和缓存管理
  /// - 在Repository层自动更新
  DateTime? updatedAt;

  /// 检查VIP是否有效
  /// 
  /// 【返回值】
  /// - true: VIP有效
  /// - false: VIP无效或已过期
  /// 
  /// 【使用示例】
  /// ```dart
  /// if (user.isVipValid) {
  ///   // 显示VIP功能
  /// }
  /// ```
  bool get isVipValid {
    if (!isVip || vipExpireTime == null) return false;
    return vipExpireTime!.isAfter(DateTime.now());
  }

  /// 获取VIP剩余天数
  /// 
  /// 【返回值】
  /// 返回剩余天数，如果已过期或非VIP返回0
  /// 
  /// 【使用示例】
  /// ```dart
  /// print('VIP剩余${user.vipRemainingDays}天');
  /// ```
  int get vipRemainingDays {
    if (!isVipValid) return 0;
    return vipExpireTime!.difference(DateTime.now()).inDays;
  }

  /// 获取显示名称
  /// 
  /// 【返回值】
  /// 优先返回用户名，如果为空则返回邮箱前缀
  String get displayName {
    if (username.isNotEmpty) return username;
    return email.split('@').first;
  }

  /// 获取头像显示地址
  /// 
  /// 【返回值】
  /// 返回头像URL，如果为空返回默认头像
  String get avatarUrl {
    return avatar ?? 'https://via.placeholder.com/150';
  }

  /// 转换为Map
  /// 
  /// 【返回值】
  /// 返回包含用户信息的Map
  /// 
  /// 【使用场景】
  /// - JSON序列化
  /// - 数据传输
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'avatar': avatar,
      'phone': phone,
      'isVip': isVip,
      'vipExpireTime': vipExpireTime?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  /// 从Map创建对象
  /// 
  /// 【参数】
  /// - map: 包含用户信息的Map
  /// 
  /// 【返回值】
  /// 返回UserModel实例
  /// 
  /// 【使用场景】
  /// - JSON反序列化
  /// - 数据接收
  factory UserModel.fromMap(Map<String, dynamic> map) {
    final user = UserModel()
      ..id = map['id'] ?? Isar.autoIncrement
      ..username = map['username'] ?? ''
      ..email = map['email'] ?? ''
      ..avatar = map['avatar']
      ..phone = map['phone']
      ..isVip = map['isVip'] ?? false
      ..vipExpireTime = map['vipExpireTime'] != null 
          ? DateTime.parse(map['vipExpireTime']) 
          : null
      ..createdAt = map['createdAt'] != null 
          ? DateTime.parse(map['createdAt']) 
          : DateTime.now()
      ..updatedAt = map['updatedAt'] != null 
          ? DateTime.parse(map['updatedAt']) 
          : null;
    return user;
  }
}
