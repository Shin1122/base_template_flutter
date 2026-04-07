library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:base_template/core/services/network_service.dart';
import 'package:base_template/core/services/global_controller.dart';
import 'package:base_template/core/services/cache_service.dart';
import 'package:base_template/core/utils/date_utils.dart' as app_date;
import 'package:base_template/core/utils/crypto_utils.dart';
import 'package:base_template/widgets/empty_state_widget.dart';
import 'package:base_template/widgets/skeleton_widget.dart';

class EngineeringDemoPage extends StatelessWidget {
  const EngineeringDemoPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('工程化功能演示'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('网络状态监控', [
            _buildNetworkStatusCard(),
          ]),
          _buildSection('全局状态管理', [
            _buildGlobalStateCard(),
          ]),
          _buildSection('缓存服务', [
            _buildCacheCard(),
          ]),
          _buildSection('工具类演示', [
            _buildUtilsCard(),
          ]),
          _buildSection('UI组件库', [
            _buildUIComponentsCard(context),
          ]),
        ],
      ),
    );
  }
  
  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F2937),
            ),
          ),
        ),
        ...children,
        const SizedBox(height: 16),
      ],
    );
  }
  
  Widget _buildNetworkStatusCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Obx(() {
        final status = NetworkService.to.status.value;
        final connectionType = NetworkService.to.connectionType.value;
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  status == NetworkStatus.online
                      ? Icons.wifi
                      : Icons.wifi_off,
                  color: status == NetworkStatus.online
                      ? Colors.green
                      : Colors.red,
                ),
                const SizedBox(width: 8),
                Text(
                  status == NetworkStatus.online ? '在线' : '离线',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '连接类型: ${connectionType.toString()}',
              style: const TextStyle(color: Color(0xFF6B7280)),
            ),
          ],
        );
      }),
    );
  }
  
  Widget _buildGlobalStateCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '全局加载状态',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              ElevatedButton(
                onPressed: () {
                  GlobalController.to.showLoading('加载中...');
                  Future.delayed(const Duration(seconds: 2), () {
                    GlobalController.to.hideLoading();
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                ),
                child: const Text('显示加载'),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {
                  GlobalController.to.setError('这是一个错误示例');
                  Get.snackbar(
                    '错误',
                    GlobalController.to.errorMessage.value,
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('显示错误'),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildCacheCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '缓存操作',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              ElevatedButton(
                onPressed: () async {
                  await CacheService.to.set(
                    'demo_key',
                    '缓存数据',
                    duration: const Duration(minutes: 5),
                  );
                  Get.snackbar('成功', '数据已缓存');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                ),
                child: const Text('写入缓存'),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {
                  final data = CacheService.to.getString('demo_key');
                  Get.snackbar(
                    '读取缓存',
                    data ?? '缓存不存在或已过期',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('读取缓存'),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildUtilsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '日期工具',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text('当前时间: ${app_date.DateUtils.formatDateTime(DateTime.now())}'),
          Text('今天: ${app_date.DateUtils.isToday(DateTime.now())}'),
          const SizedBox(height: 12),
          const Text(
            '加密工具',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text('MD5: ${CryptoUtils.md5Hash('hello')}'),
          Text('Base64: ${CryptoUtils.base64Encode('hello')}'),
        ],
      ),
    );
  }
  
  Widget _buildUIComponentsCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '骨架屏',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          const ListTileSkeleton(),
          const SizedBox(height: 12),
          const Text(
            '空状态',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 150,
            child: const NoDataState(),
          ),
        ],
      ),
    );
  }
}
