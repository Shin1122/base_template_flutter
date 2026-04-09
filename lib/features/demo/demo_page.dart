// 综合功能演示页面
// 
// ## 文件说明
// 本文件演示应用的所有核心功能，包括网络、缓存、UI 组件、工具类等。
// 
// ## 主要功能
// 1. 网络状态监控
// 2. 全局状态管理
// 3. 缓存服务
// 4. 工具类演示
// 5. UI 组件库
// 6. 权限服务
// 7. 多语言切换

library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:base_template/core/services/network_service.dart';
import 'package:base_template/core/services/global_controller.dart';
import 'package:base_template/core/services/cache_service.dart';
import 'package:base_template/core/services/permission_service.dart';
import 'package:base_template/core/utils/date_utils.dart' as app_date;
import 'package:base_template/core/utils/crypto_utils.dart' as crypto;
import 'i18n_demo_page.dart';

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('功能演示'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildFeatureCard(
            context,
            '多语言切换',
            '支持 25 种语言，实时切换',
            Icons.language,
            () {
              Get.to(() => const I18nDemoPage());
            },
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            context,
            '网络状态',
            '实时监控网络连接状态',
            Icons.wifi,
            () => _showNetworkDemo(context),
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            context,
            '全局状态',
            '加载、错误等全局状态管理',
            Icons.dashboard,
            () => _showGlobalStateDemo(context),
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            context,
            '缓存服务',
            '数据缓存管理',
            Icons.storage,
            () => _showCacheDemo(context),
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            context,
            '权限服务',
            '系统权限请求',
            Icons.security,
            () => _showPermissionDemo(context),
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            context,
            '工具类',
            '日期、加密等工具',
            Icons.build,
            () => _showUtilsDemo(context),
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            context,
            'UI 组件',
            '空状态、骨架屏等组件',
            Icons.widgets,
            () => _showUIComponentsDemo(context),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }

  void _showNetworkDemo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.wifi),
                const SizedBox(width: 12),
                Text(
                  '网络状态监控',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 24),
            Obx(() {
              final status = NetworkService.to.status.value;
              final connectionType = NetworkService.to.connectionType.value;
              
              return Column(
                children: [
                  _buildInfoRow(
                    context,
                    '网络状态',
                    status == NetworkStatus.online ? '在线' : '离线',
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    context,
                    '连接类型',
                    connectionType.toString().split('.').last,
                  ),
                ],
              );
            }),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  NetworkService.to.checkConnection();
                  showToast('网络状态已更新', context: context);
                },
                icon: const Icon(Icons.refresh),
                label: const Text('刷新状态'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showGlobalStateDemo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '全局状态管理',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  GlobalController.to.showLoading('加载中...');
                  Future.delayed(const Duration(seconds: 2), () {
                    GlobalController.to.hideLoading();
                    if (context.mounted) {
                      showToast('加载完成', context: context);
                    }
                  });
                },
                icon: const Icon(Icons.hourglass_empty),
                label: const Text('显示加载'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  showToast('这是一个错误提示', context: context);
                },
                icon: const Icon(Icons.error_outline),
                label: const Text('显示错误'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  showToast('操作成功', context: context);
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('显示成功'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCacheDemo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '缓存服务',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  await CacheService.to.set('test_key', 'test_value');
                  if (context.mounted) {
                    showToast('已缓存 test_key: test_value', context: context);
                  }
                },
                icon: const Icon(Icons.save),
                label: const Text('写入缓存'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  final value = CacheService.to.get<String>('test_key');
                  if (context.mounted) {
                    showToast('test_key: ${value ?? "null"}', context: context);
                  }
                },
                icon: const Icon(Icons.folder_open),
                label: const Text('读取缓存'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  await CacheService.to.clear();
                  if (context.mounted) {
                    showToast('缓存已清除', context: context);
                  }
                },
                icon: const Icon(Icons.delete_sweep),
                label: const Text('清除缓存'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPermissionDemo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '权限服务',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final granted = await PermissionService.to.requestCamera();
                  if (context.mounted) {
                    showToast(
                      granted ? '已授权' : '已拒绝',
                      context: context,
                    );
                  }
                },
                icon: const Icon(Icons.camera_alt),
                label: const Text('请求相机权限'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final granted = await PermissionService.to.requestStorage();
                  if (context.mounted) {
                    showToast(
                      granted ? '已授权' : '已拒绝',
                      context: context,
                    );
                  }
                },
                icon: const Icon(Icons.folder),
                label: const Text('请求存储权限'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showUtilsDemo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '工具类演示',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            _buildInfoRow(
              context,
              '当前时间',
              app_date.DateUtils.formatDateTime(DateTime.now()),
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              context,
              '格式化日期',
              app_date.DateUtils.formatDate(DateTime.now()),
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              context,
              '格式化时间',
              app_date.DateUtils.formatTime(DateTime.now()),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  final hashed = crypto.CryptoUtils.sha256Hash('Hello World');
                  showToast(
                    '原文：Hello World\nSHA256: $hashed',
                    context: context,
                  );
                },
                icon: const Icon(Icons.lock),
                label: const Text('哈希加密演示'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showUIComponentsDemo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'UI 组件演示',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            Text(
              '空状态组件和骨架屏组件已在项目中定义，\n可以在 widgets 目录下找到相关实现。',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Text(
            '$label：',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
