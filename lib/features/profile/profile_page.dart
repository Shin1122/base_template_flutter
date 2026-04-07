// 个人中心页
// 
// 【文件作用】
// 展示用户个人信息和常用功能入口
// 作为用户管理个人账户的主要页面
// 
// 【使用场景】
// - 查看个人资料
// - 编辑用户信息
// - 管理VIP会员
// - 查看历史记录和收藏
// - 退出登录
// 
// 【设计理念】
// - 卡片式布局，信息层次清晰
// - 头像区域突出展示用户身份
// - 功能入口分组排列
// - Tailwind风格的现代UI
// 
// 【架构说明】
// - ProfileController: 管理用户数据和操作
// - ProfilePage: 渲染个人中心UI
// 
// 【功能模块】
// 1. 用户信息卡片 - 头像、用户名、邮箱
// 2. 功能菜单 - 编辑资料、VIP、历史、收藏
// 3. 退出登录 - 底部独立按钮
// 
// 【使用示例】
// ```dart
// // 作为Tab页面使用
// const ProfilePage()
// 
// // 路由跳转
// Get.toNamed(Routes.profile);
// ```
// 
// 【注意事项】
// - VIP功能可通过AppConfig.isVipEnabled控制显示
// - 用户数据从本地数据库加载
// - 退出登录会清空导航栈
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/routes.dart';
import '../../core/constants/app_config.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';

/// 个人中心控制器
/// 
/// 【作用】
/// 管理个人中心页面的数据和业务逻辑
/// 
/// 【职责】
/// - 加载用户信息
/// - 处理功能跳转
/// - 执行退出登录
/// 
/// 【状态管理】
/// - user: 当前用户信息
/// 
/// 【生命周期】
/// - onInit: 自动加载用户信息
/// 
/// 【使用示例】
/// ```dart
/// // 在页面中使用
/// class ProfilePage extends GetView<ProfileController> {
///   @override
///   Widget build(BuildContext context) {
///     return Obx(() => Text(controller.user.value?.username ?? '未登录'));
///   }
/// }
/// ```
class ProfileController extends GetxController {
  /// 用户仓库实例
  /// 
  /// 【作用】
  /// 提供用户数据的读取和操作
  /// 
  /// 【使用场景】
  /// - 加载用户信息
  /// - 更新用户数据
  final UserRepository _userRepository = UserRepository();
  
  /// 当前用户
  /// 
  /// 【作用】
  /// 存储当前登录用户的信息
  /// 
  /// 【类型】
  /// Rxn<UserModel> - 可空的响应式用户模型
  /// 
  /// 【值说明】
  /// - null: 未登录或无用户数据
  /// - UserModel: 已登录用户信息
  /// 
  /// 【响应式】
  /// 使用Rxn实现响应式，用户信息变化时自动更新UI
  final user = Rxn<UserModel>();

  /// 初始化生命周期
  /// 
  /// 【作用】
  /// 控制器创建时自动加载用户信息
  /// 
  /// 【调用时机】
  /// 控制器被Get.put()或Get.lazyPut()创建时
  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  /// 加载用户信息
  /// 
  /// 【作用】
  /// 从本地数据库加载用户信息
  /// 
  /// 【流程】
  /// 1. 查询所有用户
  /// 2. 取第一个用户作为当前用户
  /// 
  /// 【注意事项】
  /// 当前实现简单，实际项目可能需要：
  /// - 根据登录状态加载
  /// - 从缓存或Token获取用户ID
  /// - 处理多用户场景
  Future<void> _loadUser() async {
    final users = await _userRepository.getAllUsers();
    if (users.isNotEmpty) {
      user.value = users.first;
    }
  }

  /// 跳转VIP页
  /// 
  /// 【作用】
  /// 导航到VIP会员购买页面
  /// 
  /// 【使用场景】
  /// 用户点击"VIP会员"菜单项
  void goToVip() {
    Get.toNamed(Routes.vip);
  }

  /// 退出登录
  /// 
  /// 【作用】
  /// 清除登录状态并返回登录页
  /// 
  /// 【流程】
  /// 1. 清空用户数据（可选）
  /// 2. 清空导航栈
  /// 3. 跳转到登录页
  /// 
  /// 【注意事项】
  /// - 使用offAllNamed清空导航栈
  /// - 实际项目需要清除Token和缓存
  Future<void> logout() async {
    Get.offAllNamed(Routes.login);
  }
}

/// 个人中心视图
/// 
/// 【作用】
/// 渲染个人中心页面的UI界面
/// 
/// 【设计风格】
/// - Tailwind风格的现代UI
/// - 卡片式布局
/// - 圆角和阴影效果
/// 
/// 【组件结构】
/// Scaffold
/// └── SafeArea
///       └── SingleChildScrollView
///             ├── 用户信息卡片
///             ├── 功能菜单卡片
///             └── 退出登录按钮
/// 
/// 【使用示例】
/// ```dart
/// // 作为Tab页面使用
/// const ProfilePage()
/// ```
class ProfilePage extends GetView<ProfileController> {
  /// 构造函数
  /// 
  /// 【参数】
  /// - key: Widget的标识key（可选）
  const ProfilePage({super.key});

  /// 构建UI
  /// 
  /// 【作用】
  /// 构建个人中心页面的完整UI
  /// 
  /// 【布局结构】
  /// Scaffold
  /// └── SafeArea
  ///       └── SingleChildScrollView
  ///             ├── 用户信息卡片（头像 + 用户名 + 邮箱）
  ///             ├── 功能菜单卡片
  ///             │   ├── 编辑资料
  ///             │   ├── VIP会员（条件显示）
  ///             │   ├── 历史记录
  ///             │   └── 我的收藏
  ///             └── 退出登录按钮
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Obx(() {
          final user = controller.user.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: const Color(0xFF6366F1),
                          borderRadius: BorderRadius.circular(36),
                        ),
                        child: Center(
                          child: Text(
                            (user?.username ?? 'U').substring(0, 1).toUpperCase(),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.username ?? '未登录',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              user?.email ?? '',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildMenuItem(
                        icon: Icons.person_outline,
                        title: '编辑资料',
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 56),
                      _buildMenuItem(
                        icon: Icons.notifications_outlined,
                        title: '消息中心',
                        onTap: () => Get.toNamed(Routes.message),
                      ),
                      const Divider(height: 1, indent: 56),
                      _buildMenuItem(
                        icon: Icons.feedback_outlined,
                        title: '意见反馈',
                        onTap: () => Get.toNamed(Routes.feedback),
                      ),
                      const Divider(height: 1, indent: 56),
                      if (AppConfig.isVipEnabled) ...[
                        _buildMenuItem(
                          icon: Icons.diamond_outlined,
                          title: 'VIP会员',
                          trailing: user?.isVip == true
                              ? _buildBadge('已开通', const Color(0xFF10B981))
                              : null,
                          onTap: controller.goToVip,
                        ),
                        const Divider(height: 1, indent: 56),
                      ],
                      _buildMenuItem(
                        icon: Icons.history,
                        title: '历史记录',
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 56),
                      _buildMenuItem(
                        icon: Icons.favorite_outline,
                        title: '我的收藏',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: _buildMenuItem(
                    icon: Icons.logout,
                    title: '退出登录',
                    iconColor: const Color(0xFFEF4444),
                    titleColor: const Color(0xFFEF4444),
                    onTap: controller.logout,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  /// 构建菜单项
  /// 
  /// 【作用】
  /// 创建统一风格的菜单列表项
  /// 
  /// 【参数】
  /// - icon: 图标
  /// - title: 标题
  /// - trailing: 右侧组件（可选）
  /// - iconColor: 图标颜色（可选）
  /// - titleColor: 标题颜色（可选）
  /// - onTap: 点击回调（可选）
  /// 
  /// 【返回值】
  /// 返回一个InkWell包裹的Padding组件
  /// 
  /// 【样式特点】
  /// - 左侧彩色图标背景
  /// - 中间标题文字
  /// - 右侧箭头或自定义组件
  /// - 点击水波纹效果
  /// 
  /// 【使用示例】
  /// ```dart
  /// _buildMenuItem(
  ///   icon: Icons.settings,
  ///   title: '设置',
  ///   onTap: () => Get.toNamed(Routes.settings),
  /// )
  /// ```
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    Widget? trailing,
    Color? iconColor,
    Color? titleColor,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: (iconColor ?? const Color(0xFF6366F1)).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 22,
                color: iconColor ?? const Color(0xFF6366F1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: titleColor ?? const Color(0xFF1F2937),
                ),
              ),
            ),
            if (trailing != null) trailing else const Icon(Icons.chevron_right, color: Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }

  /// 构建徽章
  /// 
  /// 【作用】
  /// 创建状态徽章标签
  /// 
  /// 【参数】
  /// - text: 徽章文字
  /// - color: 徽章颜色
  /// 
  /// 【返回值】
  /// 返回一个Container包裹的Text组件
  /// 
  /// 【样式特点】
  /// - 圆角矩形
  /// - 半透明背景
  /// - 彩色文字
  /// 
  /// 【使用场景】
  /// - VIP状态标签
  /// - 认证状态标签
  /// - 其他状态标识
  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}
