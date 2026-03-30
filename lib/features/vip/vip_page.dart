/// VIP会员页
/// 
/// 【文件作用】
/// VIP会员购买页面
/// 展示会员套餐和支付入口
/// 
/// 【使用场景】
/// - 用户购买VIP会员
/// - 查看会员权益
/// - 选择会员套餐
/// 
/// 【设计理念】
/// - 突出展示会员权益
/// - 套餐卡片式展示
/// - 推荐和最划算标签
/// - 渐变色头部装饰
/// 
/// 【架构说明】
/// - VipController: 管理套餐选择和购买逻辑
/// - VipPlan: VIP套餐数据模型
/// - VipPage: 渲染VIP页面UI
/// 
/// 【功能模块】
/// 1. 头部Banner - VIP图标和权益说明
/// 2. 套餐列表 - 月度/季度/年度套餐
/// 3. 购买按钮 - 底部固定按钮
/// 
/// 【使用示例】
/// ```dart
/// // 路由跳转到VIP页
/// Get.toNamed(Routes.vip);
/// ```
/// 
/// 【注意事项】
/// - 支付功能为预留接口，需要自行接入
/// - 套餐价格和时长可根据实际需求调整
/// - 可以添加更多权益说明
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/utils/extensions.dart';

/// VIP控制器
/// 
/// 【作用】
/// 管理VIP页面的状态和购买逻辑
/// 
/// 【职责】
/// - 管理套餐选择
/// - 处理购买流程
/// - 管理加载状态
/// 
/// 【状态管理】
/// - selectedPlan: 选中的套餐索引
/// - isLoading: 购买加载状态
/// - plans: 套餐列表
/// 
/// 【使用示例】
/// ```dart
/// // 在页面中使用
/// class VipPage extends GetView<VipController> {
///   @override
///   Widget build(BuildContext context) {
///     return Obx(() => Text('选中: ${controller.selectedPlan.value}'));
///   }
/// }
/// ```
class VipController extends GetxController {
  /// 选中的套餐索引
  /// 
  /// 【作用】
  /// 记录用户当前选中的套餐
  /// 
  /// 【值范围】
  /// 0 到 plans.length - 1
  /// 
  /// 【响应式】
  /// 使用.obs实现响应式，选择变化时自动更新UI
  final selectedPlan = 0.obs;
  
  /// 加载状态
  /// 
  /// 【作用】
  /// 控制购买按钮的加载状态
  /// 
  /// 【值说明】
  /// - true: 正在处理支付
  /// - false: 空闲状态
  final isLoading = false.obs;

  /// VIP套餐列表
  /// 
  /// 【作用】
  /// 定义所有可购买的VIP套餐
  /// 
  /// 【套餐结构】
  /// 1. 月度会员 - 18元/30天
  /// 2. 季度会员 - 48元/90天（推荐）
  /// 3. 年度会员 - 128元/365天（最划算）
  /// 
  /// 【扩展建议】
  /// - 可以从服务器动态获取套餐
  /// - 可以添加更多套餐类型
  /// - 可以添加折扣活动
  final List<VipPlan> plans = [
    VipPlan(
      id: 'monthly',
      name: '月度会员',
      price: 18.0,
      originalPrice: 30.0,
      duration: '30天',
    ),
    VipPlan(
      id: 'quarterly',
      name: '季度会员',
      price: 48.0,
      originalPrice: 90.0,
      duration: '90天',
      isRecommended: true,
    ),
    VipPlan(
      id: 'yearly',
      name: '年度会员',
      price: 128.0,
      originalPrice: 360.0,
      duration: '365天',
      isBestValue: true,
    ),
  ];

  /// 选择套餐
  /// 
  /// 【作用】
  /// 更新用户选中的套餐
  /// 
  /// 【参数】
  /// - index: 套餐索引
  /// 
  /// 【效果】
  /// - 更新selectedPlan的值
  /// - 触发UI响应式更新
  /// - 套餐卡片显示选中状态
  void selectPlan(int index) {
    selectedPlan.value = index;
  }

  /// 购买VIP
  /// 
  /// 【作用】
  /// 执行VIP购买流程
  /// 
  /// 【流程】
  /// 1. 设置加载状态
  /// 2. 调用支付接口（预留）
  /// 3. 处理支付结果
  /// 4. 重置加载状态
  /// 
  /// 【注意事项】
  /// 当前为示例实现，实际项目需要：
  /// - 接入支付SDK（支付宝/微信）
  /// - 处理支付回调
  /// - 更新用户VIP状态
  /// - 同步服务器
  Future<void> purchase() async {
    isLoading.value = true;

    try {
      await Future.delayed(const Duration(seconds: 2));
      Get.context?.showSuccess('支付功能预留接口，请联系开发者接入');
    } catch (e) {
      Get.context?.showError('支付失败: $e');
    } finally {
      isLoading.value = false;
    }
  }
}

/// VIP套餐模型
/// 
/// 【作用】
/// 定义VIP套餐的数据结构
/// 
/// 【属性】
/// - id: 套餐唯一标识
/// - name: 套餐名称
/// - price: 现价
/// - originalPrice: 原价
/// - duration: 有效期
/// - isRecommended: 是否推荐
/// - isBestValue: 是否最划算
/// 
/// 【使用场景】
/// 用于构建套餐卡片UI
/// 
/// 【设计建议】
/// - 价格要有明显优惠
/// - 推荐标签要突出
/// - 有效期要清晰
class VipPlan {
  /// 套餐唯一标识
  final String id;
  
  /// 套餐名称
  final String name;
  
  /// 现价
  final double price;
  
  /// 原价
  final double originalPrice;
  
  /// 有效期
  final String duration;
  
  /// 是否推荐
  final bool isRecommended;
  
  /// 是否最划算
  final bool isBestValue;

  /// 构造函数
  /// 
  /// 【参数】
  /// - id: 套餐ID
  /// - name: 套餐名称
  /// - price: 现价
  /// - originalPrice: 原价
  /// - duration: 有效期
  /// - isRecommended: 是否推荐（默认false）
  /// - isBestValue: 是否最划算（默认false）
  VipPlan({
    required this.id,
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.duration,
    this.isRecommended = false,
    this.isBestValue = false,
  });
}

/// VIP页视图
/// 
/// 【作用】
/// 渲染VIP会员页面的UI界面
/// 
/// 【设计风格】
/// - 渐变色头部Banner
/// - 卡片式套餐列表
/// - 单选按钮选择
/// - 底部固定购买按钮
/// 
/// 【组件结构】
/// Scaffold
/// ├── AppBar
/// ├── 头部Banner
/// ├── 套餐列表
/// └── 购买按钮
/// 
/// 【使用示例】
/// ```dart
/// // 在路由中使用
/// GetPage(
///   name: Routes.vip,
///   page: () => const VipPage(),
///   binding: BindingsBuilder(() {
///     Get.lazyPut(() => VipController());
///   }),
/// )
/// ```
class VipPage extends GetView<VipController> {
  /// 构造函数
  /// 
  /// 【参数】
  /// - key: Widget的标识key（可选）
  const VipPage({super.key});

  /// 构建UI
  /// 
  /// 【作用】
  /// 构建VIP页面的完整UI
  /// 
  /// 【布局结构】
  /// Scaffold
  /// ├── AppBar（标题栏）
  /// ├── 头部Banner（渐变背景 + VIP图标）
  /// ├── 套餐列表（ListView）
  /// └── 购买按钮（底部固定）
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6366F1),
        elevation: 0,
        title: const Text(
          'VIP会员',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              children: [
                Icon(Icons.diamond, size: 56, color: Colors.white),
                SizedBox(height: 16),
                Text(
                  '开通VIP会员',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '解锁全部高级功能',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.plans.length,
              itemBuilder: (context, index) {
                final plan = controller.plans[index];
                return Obx(() => _buildPlanCard(plan, index));
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Obx(() => Container(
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
                        onTap: controller.isLoading.value ? null : controller.purchase,
                        borderRadius: BorderRadius.circular(12),
                        child: Center(
                          child: controller.isLoading.value
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : const Text(
                                  '立即开通',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  )),
            ),
          ),
        ],
      ),
    );
  }

  /// 构建套餐卡片
  /// 
  /// 【作用】
  /// 创建单个VIP套餐的选择卡片
  /// 
  /// 【参数】
  /// - plan: 套餐数据
  /// - index: 套餐索引
  /// 
  /// 【返回值】
  /// 返回一个GestureDetector包裹的Container
  /// 
  /// 【样式特点】
  /// - 白色背景卡片
  /// - 左侧单选按钮
  /// - 中间套餐信息
  /// - 右侧价格信息
  /// - 选中时显示主题色边框
  /// 
  /// 【布局结构】
  /// Row
  /// ├── 单选按钮
  /// ├── 套餐信息（名称 + 标签 + 时长）
  /// └── 价格信息（现价 + 原价）
  Widget _buildPlanCard(VipPlan plan, int index) {
    final isSelected = controller.selectedPlan.value == index;

    return GestureDetector(
      onTap: () => controller.selectPlan(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF6366F1) : const Color(0xFFE5E7EB),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? const Color(0xFF6366F1) : const Color(0xFFD1D5DB),
                  width: 2,
                ),
                color: isSelected ? const Color(0xFF6366F1) : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        plan.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      if (plan.isRecommended) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF59E0B),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '推荐',
                            style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                      if (plan.isBestValue) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEF4444),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '最划算',
                            style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    plan.duration,
                    style: const TextStyle(color: Color(0xFF6B7280), fontSize: 14),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '¥${plan.price}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFEF4444),
                  ),
                ),
                Text(
                  '¥${plan.originalPrice}',
                  style: const TextStyle(
                    decoration: TextDecoration.lineThrough,
                    color: Color(0xFF9CA3AF),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
