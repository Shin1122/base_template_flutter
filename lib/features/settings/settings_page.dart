/// 设置页
/// 
/// 【文件作用】
/// 应用设置功能页面
/// 提供用户自定义应用行为和外观的入口
/// 
/// 【使用场景】
/// - 切换深色/浅色主题
/// - 管理通知设置
/// - 选择应用语言
/// - 查看关于信息
/// - 清除应用缓存
/// 
/// 【设计理念】
/// - 分组卡片式布局
/// - 设置项分类清晰
/// - 开关类设置使用Switch
/// - 选择类设置使用底部弹窗
/// 
/// 【架构说明】
/// - SettingsController: 管理设置状态和操作
/// - SettingsPage: 渲染设置页UI
/// 
/// 【功能模块】
/// 1. 外观设置 - 深色模式
/// 2. 通知设置 - 消息通知
/// 3. 其他设置 - 语言、关于、清除缓存
/// 
/// 【使用示例】
/// ```dart
/// // 作为Tab页面使用
/// const SettingsPage()
/// 
/// // 路由跳转
/// Get.toNamed(Routes.settings);
/// ```
/// 
/// 【注意事项】
/// - 设置会自动保存到本地数据库
/// - 主题切换会立即生效
/// - 清除缓存需要用户确认
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/theme_controller.dart';
import '../../data/repositories/settings_repository.dart';

/// 设置页控制器
/// 
/// 【作用】
/// 管理设置页面的状态和业务逻辑
/// 
/// 【职责】
/// - 加载和保存设置
/// - 处理主题切换
/// - 管理通知开关
/// - 显示各种弹窗
/// 
/// 【状态管理】
/// - isDarkMode: 深色模式状态
/// - isNotificationEnabled: 通知开关状态
/// 
/// 【生命周期】
/// - onInit: 自动加载设置
/// 
/// 【使用示例】
/// ```dart
/// // 在页面中使用
/// class SettingsPage extends GetView<SettingsController> {
///   @override
///   Widget build(BuildContext context) {
///     return Obx(() => Switch(
///       value: controller.isDarkMode.value,
///       onChanged: controller.toggleDarkMode,
///     ));
///   }
/// }
/// ```
class SettingsController extends GetxController {
  /// 设置仓库实例
  /// 
  /// 【作用】
  /// 提供应用设置的存储和读取
  /// 
  /// 【使用场景】
  /// - 加载用户设置
  /// - 保存设置变更
  final SettingsRepository _settingsRepository = SettingsRepository();
  
  /// 主题控制器
  /// 
  /// 【作用】
  /// 管理应用主题状态
  /// 
  /// 【使用场景】
  /// - 切换深色/浅色主题
  /// - 获取当前主题状态
  final ThemeController _themeController = Get.find<ThemeController>();

  /// 是否暗色模式
  /// 
  /// 【作用】
  /// 控制深色模式的开关状态
  /// 
  /// 【值说明】
  /// - true: 深色模式
  /// - false: 浅色模式
  /// 
  /// 【响应式】
  /// 使用.obs实现响应式，状态变化时自动更新UI
  final isDarkMode = false.obs;
  
  /// 是否启用通知
  /// 
  /// 【作用】
  /// 控制应用通知的开关状态
  /// 
  /// 【值说明】
  /// - true: 启用通知
  /// - false: 禁用通知
  /// 
  /// 【注意事项】
  /// 实际项目需要配合系统通知权限
  final isNotificationEnabled = true.obs;

  /// 初始化生命周期
  /// 
  /// 【作用】
  /// 控制器创建时自动加载设置
  /// 
  /// 【调用时机】
  /// 控制器被Get.put()或Get.lazyPut()创建时
  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  /// 加载设置
  /// 
  /// 【作用】
  /// 从本地数据库加载用户设置
  /// 
  /// 【流程】
  /// 1. 读取设置数据
  /// 2. 更新状态变量
  /// 3. 应用主题设置
  /// 
  /// 【注意事项】
  /// 如果设置不存在，使用默认值
  Future<void> _loadSettings() async {
    final settings = await _settingsRepository.getSettings();
    if (settings != null) {
      isDarkMode.value = settings.isDarkMode;
      isNotificationEnabled.value = settings.isNotificationEnabled;
      _themeController.setDarkMode(settings.isDarkMode);
    }
  }

  /// 切换暗色模式
  /// 
  /// 【作用】
  /// 切换深色/浅色主题
  /// 
  /// 【参数】
  /// - value: 目标状态
  /// 
  /// 【流程】
  /// 1. 更新状态变量
  /// 2. 应用主题变更
  /// 3. 保存到数据库
  /// 
  /// 【效果】
  /// - 立即切换应用主题
  /// - 状态持久化保存
  Future<void> toggleDarkMode(bool value) async {
    isDarkMode.value = value;
    _themeController.setDarkMode(value);
    await _settingsRepository.setDarkMode(value);
  }

  /// 切换通知开关
  /// 
  /// 【作用】
  /// 切换应用通知的启用状态
  /// 
  /// 【参数】
  /// - value: 目标状态
  /// 
  /// 【流程】
  /// 1. 更新状态变量
  /// 2. 保存到数据库
  /// 
  /// 【注意事项】
  /// 实际项目需要：
  /// - 请求系统通知权限
  /// - 注册/注销推送服务
  Future<void> toggleNotification(bool value) async {
    isNotificationEnabled.value = value;
    await _settingsRepository.setNotificationEnabled(value);
  }

  /// 清除缓存
  /// 
  /// 【作用】
  /// 显示确认对话框并清除应用缓存
  /// 
  /// 【流程】
  /// 1. 显示确认对话框
  /// 2. 用户确认后执行清除
  /// 3. 显示成功提示
  /// 
  /// 【注意事项】
  /// 当前为示例实现，实际项目需要：
  /// - 清除图片缓存
  /// - 清除网络缓存
  /// - 清除临时文件
  void clearCache() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('清除缓存'),
        content: const Text('确定要清除缓存吗？'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('取消', style: TextStyle(color: Color(0xFF6B7280))),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              Get.snackbar('成功', '缓存已清除');
            },
            child: const Text('确定', style: TextStyle(color: Color(0xFF6366F1))),
          ),
        ],
      ),
    );
  }

  /// 显示语言选择
  /// 
  /// 【作用】
  /// 显示语言选择底部弹窗
  /// 
  /// 【流程】
  /// 1. 显示底部弹窗
  /// 2. 用户选择语言
  /// 3. 应用语言设置
  /// 
  /// 【注意事项】
  /// 当前为示例实现，实际项目需要：
  /// - 使用GetX的国际化功能
  /// - 保存语言偏好
  /// - 重启应用生效
  void showLanguageSelector() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(top: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  '选择语言',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ),
              _buildLanguageOption('简体中文', true),
              _buildLanguageOption('English', false),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建语言选项
  /// 
  /// 【作用】
  /// 创建单个语言选择项
  /// 
  /// 【参数】
  /// - language: 语言名称
  /// - isSelected: 是否选中
  /// 
  /// 【返回值】
  /// 返回一个InkWell包裹的选项组件
  /// 
  /// 【样式特点】
  /// - 左侧语言名称
  /// - 右侧选中标记
  /// - 点击水波纹效果
  Widget _buildLanguageOption(String language, bool isSelected) {
    return InkWell(
      onTap: () => Get.back(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Text(
              language,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF1F2937),
              ),
            ),
            const Spacer(),
            if (isSelected)
              const Icon(Icons.check, color: Color(0xFF6366F1), size: 20),
          ],
        ),
      ),
    );
  }

  /// 显示关于
  /// 
  /// 【作用】
  /// 显示应用关于信息对话框
  /// 
  /// 【展示内容】
  /// - 应用名称
  /// - 版本号
  /// 
  /// 【扩展建议】
  /// 可以添加：
  /// - 开发者信息
  /// - 用户协议链接
  /// - 隐私政策链接
  /// - 检查更新功能
  void showAbout() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('关于'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Base Template',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '版本: 1.0.0',
              style: TextStyle(color: Color(0xFF6B7280)),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('确定', style: TextStyle(color: Color(0xFF6366F1))),
          ),
        ],
      ),
    );
  }
}

/// 设置页视图
/// 
/// 【作用】
/// 渲染设置页面的UI界面
/// 
/// 【设计风格】
/// - Tailwind风格的现代UI
/// - 分组卡片布局
/// - 开关和列表项混合
/// 
/// 【组件结构】
/// Scaffold
/// └── SafeArea
///       └── SingleChildScrollView
///             ├── 外观设置卡片
///             ├── 通知设置卡片
///             └── 其他设置卡片
/// 
/// 【使用示例】
/// ```dart
/// // 作为Tab页面使用
/// const SettingsPage()
/// ```
class SettingsPage extends GetView<SettingsController> {
  /// 构造函数
  /// 
  /// 【参数】
  /// - key: Widget的标识key（可选）
  const SettingsPage({super.key});

  /// 构建UI
  /// 
  /// 【作用】
  /// 构建设置页面的完整UI
  /// 
  /// 【布局结构】
  /// Scaffold
  /// └── SafeArea
  ///       └── SingleChildScrollView
  ///             ├── 外观设置卡片（深色模式）
  ///             ├── 通知设置卡片（消息通知）
  ///             └── 其他设置卡片（语言、关于、清除缓存）
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Text(
                        '外观',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ),
                    Obx(() => _buildSwitchItem(
                          icon: Icons.dark_mode_outlined,
                          title: '深色模式',
                          subtitle: '开启深色主题',
                          value: controller.isDarkMode.value,
                          onChanged: controller.toggleDarkMode,
                        )),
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
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Text(
                        '通知',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ),
                    Obx(() => _buildSwitchItem(
                          icon: Icons.notifications_outlined,
                          title: '消息通知',
                          subtitle: '接收推送通知',
                          value: controller.isNotificationEnabled.value,
                          onChanged: controller.toggleNotification,
                        )),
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
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Text(
                        '其他',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ),
                    _buildMenuItem(
                      icon: Icons.language,
                      title: '语言',
                      onTap: controller.showLanguageSelector,
                    ),
                    const Divider(height: 1, indent: 56),
                    _buildMenuItem(
                      icon: Icons.info_outline,
                      title: '关于',
                      onTap: controller.showAbout,
                    ),
                    const Divider(height: 1, indent: 56),
                    _buildMenuItem(
                      icon: Icons.cleaning_services_outlined,
                      title: '清除缓存',
                      onTap: controller.clearCache,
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

  /// 构建开关项
  /// 
  /// 【作用】
  /// 创建带开关的设置项
  /// 
  /// 【参数】
  /// - icon: 图标
  /// - title: 标题
  /// - subtitle: 副标题
  /// - value: 开关状态
  /// - onChanged: 状态变更回调
  /// 
  /// 【返回值】
  /// 返回一个Padding包裹的Row组件
  /// 
  /// 【样式特点】
  /// - 左侧彩色图标背景
  /// - 中间标题和副标题
  /// - 右侧Switch开关
  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.dark_mode_outlined,
              size: 22,
              color: Color(0xFF6366F1),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF6366F1),
          ),
        ],
      ),
    );
  }

  /// 构建菜单项
  /// 
  /// 【作用】
  /// 创建可点击的设置菜单项
  /// 
  /// 【参数】
  /// - icon: 图标
  /// - title: 标题
  /// - onTap: 点击回调
  /// 
  /// 【返回值】
  /// 返回一个InkWell包裹的Padding组件
  /// 
  /// 【样式特点】
  /// - 左侧彩色图标背景
  /// - 中间标题
  /// - 右侧箭头
  /// - 点击水波纹效果
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 22,
                color: const Color(0xFF6366F1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1F2937),
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}
