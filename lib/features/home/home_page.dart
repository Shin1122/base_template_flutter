// 主页
// 
// 【文件作用】
// 应用主页面，作为用户登录后的主要入口
// 包含底部Tab导航，集成多个子页面
// 
// 【使用场景】
// - 用户登录成功后的默认页面
// - 应用的核心功能入口
// - 展示用户常用功能和信息
// 
// 【设计理念】
// - 使用Cupertino风格的TabBar，符合iOS设计规范
// - 采用Material风格的页面内容，便于Android适配
// - Tailwind风格的UI设计，现代简洁
// - 模块化设计，每个Tab页面独立管理
// 
// 【架构说明】
// - HomeController: 管理Tab切换和页面列表
// - HomePage: 主页面容器，包含TabBar
// - HomePageContent: 首页内容页面
// - ProfilePage: 个人中心页面
// - SettingsPage: 设置页面
// 
// 【页面结构】
// ```
// HomePage (CupertinoTabScaffold)
// ├── TabBar (底部导航栏)
// │   ├── 首页
// │   ├── 我的
// │   └── 设置
// └── TabContent (页面内容)
//     ├── HomePageContent
//     ├── ProfilePage
//     └── SettingsPage
// ```
// 
// 【使用示例】
// ```dart
// // 路由跳转到主页
// Get.offAllNamed(Routes.home);
// 
// // 清空导航栈并跳转（登录成功后）
// Get.offAllNamed(Routes.home);
// ```
// 
// 【注意事项】
// - TabBar使用Cupertino风格，与Material风格混用
// - 每个Tab页面独立维护状态
// - VIP功能可通过AppConfig.isVipEnabled控制显示
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/routes.dart';
import '../../core/constants/app_config.dart';
import '../profile/profile_page.dart';
import '../settings/settings_page.dart';
import '../demo/demo_page.dart';
import '../../extensions/developer_tools/debug_panel/debug_panel_service.dart';

/// 主页控制器
/// 
/// 【作用】
/// 管理主页的Tab切换和页面状态
/// 
/// 【职责】
/// - 管理当前选中的Tab索引
/// - 维护Tab页面列表
/// - 处理Tab切换逻辑
/// 
/// 【状态管理】
/// - currentIndex: 当前选中的Tab索引
/// - pages: Tab页面列表
/// 
/// 【生命周期】
/// - onInit: 初始化Tab页面列表
/// 
/// 【使用示例】
/// ```dart
/// // 在页面中使用
/// class HomePage extends GetView<HomeController> {
///   @override
///   Widget build(BuildContext context) {
///     return Obx(() => Text('当前Tab: ${controller.currentIndex.value}'));
///   }
/// }
/// ```
class HomeController extends GetxController {
  /// 当前Tab索引
  /// 
  /// 【作用】
  /// 记录当前选中的Tab索引
  /// 
  /// 【值范围】
  /// - 0: 首页
  /// - 1: 我的
  /// - 2: 设置
  /// 
  /// 【响应式】
  /// 使用.obs实现响应式，Tab切换时自动更新UI
  final currentIndex = 0.obs;

  /// Tab页面列表
  /// 
  /// 【作用】
  /// 存储所有Tab对应的页面Widget
  /// 
  /// 【初始化时机】
  /// 在onInit中调用_initPages()初始化
  /// 
  /// 【页面顺序】
  /// 与tabItems的顺序一一对应
  final pages = <Widget>[];

  /// 初始化生命周期
  /// 
  /// 【作用】
  /// 在控制器创建时初始化Tab页面
  /// 
  /// 【调用时机】
  /// 控制器被Get.put()或Get.lazyPut()创建时
  @override
  void onInit() {
    super.onInit();
    _initPages();
  }

  /// 初始化Tab页面
  /// 
  /// 【作用】
  /// 创建并添加所有Tab页面到列表
  /// 
  /// 【页面列表】
  /// 1. HomePageContent - 首页内容
  /// 2. ProfilePage - 个人中心
  /// 3. SettingsPage - 设置
  /// 
  /// 【注意事项】
  /// - 页面顺序必须与tabItems顺序一致
  /// - 使用const优化性能
  void _initPages() {
    pages.addAll([
      const HomePageContent(),
      const ProfilePage(),
      const SettingsPage(),
    ]);
  }

  /// 切换Tab页面
  /// 
  /// 【作用】
  /// 更新当前选中的Tab索引
  /// 
  /// 【参数】
  /// - index: 目标Tab索引
  /// 
  /// 【效果】
  /// - 更新currentIndex的值
  /// - 触发UI响应式更新
  /// - CupertinoTabScaffold自动切换页面
  /// 
  /// 【使用示例】
  /// ```dart
  /// // 切换到第二个Tab
  /// controller.changePage(1);
  /// ```
  void changePage(int index) {
    currentIndex.value = index;
  }
}

/// Tab项配置
/// 
/// 【作用】
/// 定义单个Tab的配置信息
/// 
/// 【属性】
/// - icon: 未选中状态的图标
/// - activeIcon: 选中状态的图标
/// - label: Tab标签文字
/// 
/// 【使用场景】
/// 用于构建CupertinoTabBar的BottomNavigationBarItem
/// 
/// 【设计规范】
/// - 使用CupertinoIcons保持iOS风格
/// - 图标和文字要简洁明了
/// - 选中/未选中状态使用不同图标增强视觉反馈
class TabItem {
  /// 未选中状态的图标
  final IconData icon;
  
  /// 选中状态的图标
  final IconData activeIcon;
  
  /// Tab标签文字
  final String label;

  /// 构造函数
  /// 
  /// 【参数】
  /// - icon: 未选中图标
  /// - activeIcon: 选中图标
  /// - label: 标签文字
  const TabItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}

/// Tab配置列表
/// 
/// 【作用】
/// 定义应用底部导航栏的所有Tab项
/// 
/// 【配置项】
/// 1. 首页 - house图标
/// 2. 我的 - person图标
/// 3. 设置 - settings图标
/// 
/// 【注意事项】
/// - 顺序必须与pages列表一致
/// - 使用const优化性能
/// - 图标使用Cupertino风格
const List<TabItem> tabItems = [
  TabItem(
    icon: CupertinoIcons.house,
    activeIcon: CupertinoIcons.house_fill,
    label: '首页',
  ),
  TabItem(
    icon: CupertinoIcons.person,
    activeIcon: CupertinoIcons.person_fill,
    label: '我的',
  ),
  TabItem(
    icon: CupertinoIcons.settings,
    activeIcon: CupertinoIcons.settings_solid,
    label: '设置',
  ),
];

/// 主页视图
/// 
/// 【作用】
/// 渲染主页UI，包含底部Tab导航
/// 
/// 【设计风格】
/// - Cupertino风格的TabBar（iOS风格）
/// - 支持Tab切换动画
/// - 保持页面状态
/// 
/// 【组件结构】
/// CupertinoTabScaffold
/// ├── CupertinoTabBar (底部导航)
/// └── tabBuilder (页面构建器)
/// 
/// 【状态管理】
/// 使用GetView<HomeController>自动获取控制器
/// 使用Obx包裹需要响应式更新的部分
/// 
/// 【使用示例】
/// ```dart
/// // 在路由中使用
/// GetPage(
///   name: Routes.home,
///   page: () => const HomePage(),
///   binding: BindingsBuilder(() {
///     Get.lazyPut(() => HomeController());
///   }),
/// )
/// ```
class HomePage extends GetView<HomeController> {
  /// 构造函数
  /// 
  /// 【参数】
  /// - key: Widget的标识key（可选）
  const HomePage({super.key});

  /// 构建UI
  /// 
  /// 【作用】
  /// 构建主页的完整UI
  /// 
  /// 【布局结构】
  /// CupertinoTabScaffold
  /// ├── CupertinoTabBar (底部导航栏)
  /// │   └── BottomNavigationBarItem[] (导航项)
  /// └── tabBuilder (页面内容构建器)
  /// 
  /// 【特性】
  /// - 支持Tab切换
  /// - 保持页面状态
  /// - iOS风格的导航栏
  @override
  Widget build(BuildContext context) {
    return Obx(() => CupertinoTabScaffold(
          tabBar: CupertinoTabBar(
            items: tabItems
                .map((item) => BottomNavigationBarItem(
                      icon: Icon(item.icon),
                      activeIcon: Icon(item.activeIcon),
                      label: item.label,
                    ))
                .toList(),
            currentIndex: controller.currentIndex.value,
            onTap: controller.changePage,
          ),
          tabBuilder: (context, index) {
            return controller.pages[index];
          },
        ));
  }
}

/// 首页内容视图
/// 
/// 【作用】
/// 渲染首页的具体内容
/// 
/// 【设计风格】
/// - Tailwind风格的现代UI
/// - 卡片式布局
/// - 渐变色装饰
/// 
/// 【内容模块】
/// 1. 欢迎区域 - 问候语和VIP入口
/// 2. 推广Banner - 新用户优惠
/// 3. 快速操作 - 常用功能入口
/// 4. 最近动态 - 用户活动记录
/// 
/// 【组件结构】
/// Scaffold
/// └── SafeArea
///     └── SingleChildScrollView
///         ├── 欢迎区域
///         ├── 推广Banner
///         ├── 快速操作
///         └── 最近动态
/// 
/// 【使用示例】
/// ```dart
/// // 作为Tab页面使用
/// const HomePageContent()
/// ```
class HomePageContent extends StatelessWidget {
  /// 构造函数
  /// 
  /// 【参数】
  /// - key: Widget的标识key（可选）
  const HomePageContent({super.key});

  /// 构建UI
  /// 
  /// 【作用】
  /// 构建首页内容的完整UI
  /// 
  /// 【布局结构】
  /// Scaffold
  /// └── SafeArea
  ///     └── SingleChildScrollView
  ///         ├── 欢迎区域（问候语 + VIP按钮）
  ///         ├── 推广Banner（渐变卡片）
  ///         ├── 快速操作（三列网格）
  ///         └── 最近动态（空状态）
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '欢迎回来 👋',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '今天想做些什么？',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                  if (AppConfig.isVipEnabled)
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF6366F1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => Get.toNamed(Routes.vip),
                          borderRadius: BorderRadius.circular(12),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            child: Row(
                              children: [
                                Icon(CupertinoIcons.star_fill, color: Colors.white, size: 18),
                                SizedBox(width: 8),
                                Text(
                                  'VIP',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      CupertinoIcons.gift,
                      color: Colors.white,
                      size: 32,
                    ),
                    SizedBox(height: 12),
                    Text(
                      '新用户专享',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '注册即送7天VIP会员体验',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                '快速操作',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildQuickAction(
                      icon: CupertinoIcons.doc_text,
                      title: '文档',
                      color: const Color(0xFF10B981),
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildQuickAction(
                      icon: CupertinoIcons.photo,
                      title: '相册',
                      color: const Color(0xFFF59E0B),
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildQuickAction(
                      icon: CupertinoIcons.music_albums,
                      title: '音乐',
                      color: const Color(0xFFEF4444),
                      onTap: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildQuickAction(
                      icon: CupertinoIcons.lab_flask,
                      title: '组件演示',
                      color: const Color(0xFF6366F1),
                      onTap: () => Get.to(() => const DemoPage()),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildQuickAction(
                      icon: CupertinoIcons.antenna_radiowaves_left_right,
                      title: '调试面板',
                      color: const Color(0xFF8B5CF6),
                      onTap: () => DebugPanelService.show(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Container()),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                '最近动态',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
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
                child: const Column(
                  children: [
                    Icon(
                      CupertinoIcons.clock,
                      size: 48,
                      color: Color(0xFF9CA3AF),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '暂无动态',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建快速操作按钮
  /// 
  /// 【作用】
  /// 创建快速操作入口按钮
  /// 
  /// 【参数】
  /// - icon: 图标
  /// - title: 标题
  /// - color: 主题色
  /// - onTap: 点击回调（可选）
  /// 
  /// 【返回值】
  /// 返回一个Container包裹的Material按钮
  /// 
  /// 【样式特点】
  /// - 白色背景卡片
  /// - 彩色图标背景
  /// - 圆角和阴影
  /// - 点击水波纹效果
  /// 
  /// 【使用示例】
  /// ```dart
  /// _buildQuickAction(
  ///   icon: Icons.photo,
  ///   title: '相册',
  ///   color: Colors.orange,
  ///   onTap: () => print('打开相册'),
  /// )
  /// ```
  Widget _buildQuickAction({
    required IconData icon,
    required String title,
    required Color color,
    VoidCallback? onTap,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Column(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1F2937),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
