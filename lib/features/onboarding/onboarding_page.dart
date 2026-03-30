/// 引导页/欢迎页
/// 
/// 【文件作用】
/// 首次启动应用时展示的功能介绍页面
/// 帮助新用户了解应用的核心功能
/// 
/// 【使用场景】
/// - 用户首次安装应用后启动
/// - 展示应用的主要功能和特性
/// - 引导用户完成初始设置
/// 
/// 【设计理念】
/// - 采用滑动切换的卡片式设计
/// - 每页展示一个核心功能
/// - 支持跳过功能，尊重用户选择
/// - 完成后自动跳转到登录页
/// 
/// 【架构说明】
/// - OnboardingController: 管理页面状态和跳转逻辑
/// - OnboardingItem: 引导页内容数据模型
/// - OnboardingPage: 引导页视图
/// 
/// 【页面流程】
/// ```
/// 启动应用
///    ↓
/// SplashPage (检查是否首次启动)
///    ↓
/// OnboardingPage (首次启动)
///    ├── 第1页: 欢迎使用
///    ├── 第2页: 功能丰富
///    ├── 第3页: 开始使用
///    ↓
/// LoginPage (完成引导)
/// ```
/// 
/// 【使用示例】
/// ```dart
/// // 路由跳转到引导页
/// Get.offAllNamed(Routes.onboarding);
/// ```
/// 
/// 【注意事项】
/// - 只在首次启动时显示
/// - 完成后会标记isFirstLaunch为false
/// - 支持跳过，直接进入登录页
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/routes.dart';
import '../../data/repositories/settings_repository.dart';

/// 引导页控制器
/// 
/// 【作用】
/// 管理引导页的状态和业务逻辑
/// 
/// 【职责】
/// - 管理当前页面索引
/// - 处理页面切换
/// - 保存首次启动状态
/// - 控制页面跳转
/// 
/// 【状态管理】
/// - currentPage: 当前页面索引
/// - pageController: PageView控制器
/// - items: 引导页内容列表
/// 
/// 【生命周期】
/// - onClose: 释放PageController
/// 
/// 【使用示例】
/// ```dart
/// // 在页面中使用
/// class OnboardingPage extends GetView<OnboardingController> {
///   @override
///   Widget build(BuildContext context) {
///     return Obx(() => Text('第${controller.currentPage.value + 1}页'));
///   }
/// }
/// ```
class OnboardingController extends GetxController {
  /// 设置仓库实例
  /// 
  /// 【作用】
  /// 提供应用设置的存储和读取功能
  /// 
  /// 【使用场景】
  /// - 保存首次启动状态
  /// - 读取用户设置
  final SettingsRepository _settingsRepository = SettingsRepository();
  
  /// 当前页面索引
  /// 
  /// 【作用】
  /// 记录用户当前浏览到第几页
  /// 
  /// 【值范围】
  /// 0 到 items.length - 1
  /// 
  /// 【响应式】
  /// 使用.obs实现响应式，页面切换时自动更新指示器
  final currentPage = 0.obs;

  /// 页面控制器
  /// 
  /// 【作用】
  /// 控制PageView的滑动和跳转
  /// 
  /// 【使用场景】
  /// - 程序化切换页面
  /// - 监听页面变化
  /// 
  /// 【注意事项】
  /// 需要在onClose中dispose，防止内存泄漏
  final pageController = PageController();

  /// 引导页内容列表
  /// 
  /// 【作用】
  /// 定义所有引导页的内容
  /// 
  /// 【内容结构】
  /// 1. 欢迎使用 - 介绍应用
  /// 2. 功能丰富 - 展示特性
  /// 3. 开始使用 - 引导操作
  /// 
  /// 【扩展建议】
  /// 可以根据实际需求增加或修改引导页内容
  final List<OnboardingItem> items = [
    OnboardingItem(
      title: '欢迎使用',
      description: '这是一个功能强大的应用模板',
      icon: Icons.waving_hand,
      color: const Color(0xFF6366F1),
    ),
    OnboardingItem(
      title: '功能丰富',
      description: '集成多种常用功能和组件',
      icon: Icons.featured_play_list,
      color: const Color(0xFF10B981),
    ),
    OnboardingItem(
      title: '开始使用',
      description: '点击开始您的旅程',
      icon: Icons.rocket_launch,
      color: const Color(0xFFF59E0B),
    ),
  ];

  /// 下一页
  /// 
  /// 【作用】
  /// 切换到下一个引导页
  /// 
  /// 【逻辑】
  /// - 如果不是最后一页，切换到下一页
  /// - 如果是最后一页，完成引导并跳转
  /// 
  /// 【动画】
  /// 使用300ms的easeInOut动画
  /// 
  /// 【使用场景】
  /// 用户点击"下一步"按钮
  void nextPage() {
    if (currentPage.value < items.length - 1) {
      currentPage.value++;
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  /// 跳过引导
  /// 
  /// 【作用】
  /// 跳过剩余引导页，直接进入应用
  /// 
  /// 【使用场景】
  /// 用户点击右上角的"跳过"按钮
  /// 
  /// 【效果】
  /// - 标记首次启动为false
  /// - 跳转到登录页
  void skip() {
    _completeOnboarding();
  }

  /// 完成引导，跳转登录页
  /// 
  /// 【作用】
  /// 标记引导完成并跳转到登录页
  /// 
  /// 【流程】
  /// 1. 保存isFirstLaunch为false
  /// 2. 清空导航栈
  /// 3. 跳转到登录页
  /// 
  /// 【注意事项】
  /// 使用offAllNamed清空导航栈，防止返回到引导页
  Future<void> _completeOnboarding() async {
    await _settingsRepository.setFirstLaunch(false);
    Get.offAllNamed(Routes.login);
  }

  /// 控制器销毁时的清理工作
  /// 
  /// 【作用】
  /// 释放PageController，防止内存泄漏
  /// 
  /// 【调用时机】
  /// 当使用Get.delete()删除控制器或页面销毁时自动调用
  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

/// 引导页内容项
/// 
/// 【作用】
/// 定义单个引导页的内容数据
/// 
/// 【属性】
/// - title: 页面标题
/// - description: 页面描述
/// - icon: 页面图标
/// - color: 主题色
/// 
/// 【使用场景】
/// 用于构建引导页的UI
/// 
/// 【设计建议】
/// - 标题简洁有力
/// - 描述清晰明了
/// - 图标与内容相关
/// - 颜色与品牌协调
class OnboardingItem {
  /// 页面标题
  final String title;
  
  /// 页面描述
  final String description;
  
  /// 页面图标
  final IconData icon;
  
  /// 主题色
  final Color color;

  /// 构造函数
  /// 
  /// 【参数】
  /// - title: 标题文字
  /// - description: 描述文字
  /// - icon: 图标
  /// - color: 主题色
  OnboardingItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

/// 引导页视图
/// 
/// 【作用】
/// 渲染引导页的UI界面
/// 
/// 【设计风格】
/// - Tailwind风格的现代UI
/// - 大图标和简洁文字
/// - 页面指示器
/// - 底部操作按钮
/// 
/// 【组件结构】
/// Scaffold
/// ├── 跳过按钮（右上角）
/// ├── PageView（滑动区域）
/// │   └── 引导页内容
/// └── 底部区域
///     ├── 页面指示器
///     └── 操作按钮
/// 
/// 【交互】
/// - 支持左右滑动切换
/// - 点击按钮切换
/// - 点击跳过直接完成
/// 
/// 【使用示例】
/// ```dart
/// // 在路由中使用
/// GetPage(
///   name: Routes.onboarding,
///   page: () => const OnboardingPage(),
///   binding: BindingsBuilder(() {
///     Get.lazyPut(() => OnboardingController());
///   }),
/// )
/// ```
class OnboardingPage extends GetView<OnboardingController> {
  /// 构造函数
  /// 
  /// 【参数】
  /// - key: Widget的标识key（可选）
  const OnboardingPage({super.key});

  /// 构建UI
  /// 
  /// 【作用】
  /// 构建引导页的完整UI
  /// 
  /// 【布局结构】
  /// Scaffold
  /// └── SafeArea
  ///       ├── 跳过按钮
  ///       ├── PageView（引导页内容）
  ///       └── 底部区域（指示器 + 按钮）
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: controller.skip,
                    child: const Text(
                      '跳过',
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: (index) => controller.currentPage.value = index,
                itemCount: controller.items.length,
                itemBuilder: (context, index) {
                  final item = controller.items[index];
                  return _buildPage(item);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Obx(() => Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          controller.items.length,
                          (i) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: controller.currentPage.value == i ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: controller.currentPage.value == i
                                  ? const Color(0xFF6366F1)
                                  : const Color(0xFFE5E7EB),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      )),
                  const SizedBox(height: 24),
                  Obx(() => Container(
                        width: double.infinity,
                        height: 52,
                        decoration: BoxDecoration(
                          color: const Color(0xFF6366F1),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6366F1).withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: controller.nextPage,
                            borderRadius: BorderRadius.circular(12),
                            child: Center(
                              child: Text(
                                controller.currentPage.value == controller.items.length - 1
                                    ? '开始使用'
                                    : '下一步',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建单个引导页
  /// 
  /// 【作用】
  /// 渲染单个引导页的内容
  /// 
  /// 【参数】
  /// - item: 引导页内容数据
  /// 
  /// 【返回值】
  /// 返回一个Padding包裹的Column组件
  /// 
  /// 【布局结构】
  /// Column
  /// ├── 图标容器（带背景色）
  /// ├── 标题
  /// └── 描述
  /// 
  /// 【样式特点】
  /// - 大尺寸图标
  /// - 彩色背景
  /// - 居中对齐
  Widget _buildPage(OnboardingItem item) {
    return Padding(
      padding: const EdgeInsets.all(48),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(32),
            ),
            child: Icon(
              item.icon,
              size: 64,
              color: item.color,
            ),
          ),
          const SizedBox(height: 48),
          Text(
            item.title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            item.description,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF6B7280),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
