library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/env_config.dart';
import '../../../core/utils/env_utils.dart';

class DebugPanelController extends GetxController {
  final RxList<String> logs = <String>[].obs;
  final RxBool showPerformanceOverlay = false.obs;
  final RxBool showDebugBanner = true.obs;
  final RxString selectedEnv = 'dev'.obs;
  
  void addLog(String log) {
    logs.insert(0, '[${DateTime.now().toString()}] $log');
    if (logs.length > 100) {
      logs.removeLast();
    }
  }
  
  void clearLogs() {
    logs.clear();
  }
  
  void togglePerformanceOverlay() {
    showPerformanceOverlay.value = !showPerformanceOverlay.value;
  }
  
  void toggleDebugBanner() {
    showDebugBanner.value = !showDebugBanner.value;
  }
  
  void changeEnvironment(String env) {
    selectedEnv.value = env;
    addLog('Environment changed to: $env');
  }
  
  void clearCache() {
    addLog('Cache cleared');
  }
  
  void simulateSlowNetwork() {
    addLog('Slow network simulated');
  }
}

class DebugPanelService extends GetxService {
  static DebugPanelController? _controller;
  
  static DebugPanelController get controller {
    _controller ??= DebugPanelController();
    return _controller!;
  }
  
  static void log(String message) {
    controller.addLog(message);
  }
  
  static void show() {
    Get.dialog(
      const DebugPanelDialog(),
      barrierDismissible: true,
    );
  }
}

class DebugPanelDialog extends StatelessWidget {
  const DebugPanelDialog({super.key});
  
  @override
  Widget build(BuildContext context) {
    final controller = DebugPanelService.controller;
    
    return Dialog(
      child: Container(
        width: Get.width * 0.9,
        height: Get.height * 0.8,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '调试面板',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Get.back(),
                ),
              ],
            ),
            const Divider(),
            Expanded(
              child: DefaultTabController(
                length: 4,
                child: Column(
                  children: [
                    const TabBar(
                      tabs: [
                        Tab(text: '环境'),
                        Tab(text: '日志'),
                        Tab(text: '工具'),
                        Tab(text: '信息'),
                      ],
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          _buildEnvTab(controller),
                          _buildLogsTab(controller),
                          _buildToolsTab(controller),
                          _buildInfoTab(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildEnvTab(DebugPanelController controller) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('当前环境', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Obx(() => Text(EnvUtils.currentEnvName)),
          const SizedBox(height: 16),
          const Text('切换环境', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Obx(() => DropdownButton<String>(
            value: controller.selectedEnv.value,
            isExpanded: true,
            items: const [
              DropdownMenuItem(value: 'dev', child: Text('Development')),
              DropdownMenuItem(value: 'staging', child: Text('Staging')),
              DropdownMenuItem(value: 'prod', child: Text('Production')),
            ],
            onChanged: (value) {
              if (value != null) {
                controller.changeEnvironment(value);
              }
            },
          )),
          const SizedBox(height: 16),
          const Text('API地址', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(EnvUtils.fullApiUrl),
        ],
      ),
    );
  }
  
  Widget _buildLogsTab(DebugPanelController controller) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: controller.clearLogs,
              child: const Text('清空日志'),
            ),
          ],
        ),
        Expanded(
          child: Obx(() => ListView.builder(
            itemCount: controller.logs.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(
                  controller.logs[index],
                  style: const TextStyle(fontSize: 12),
                ),
              );
            },
          )),
        ),
      ],
    );
  }
  
  Widget _buildToolsTab(DebugPanelController controller) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('调试工具', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Obx(() => SwitchListTile(
            title: const Text('性能覆盖层'),
            value: controller.showPerformanceOverlay.value,
            onChanged: (_) => controller.togglePerformanceOverlay(),
          )),
          Obx(() => SwitchListTile(
            title: const Text('调试横幅'),
            value: controller.showDebugBanner.value,
            onChanged: (_) => controller.toggleDebugBanner(),
          )),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.delete),
            title: const Text('清除缓存'),
            onTap: controller.clearCache,
          ),
          ListTile(
            leading: const Icon(Icons.network_check),
            title: const Text('模拟慢网络'),
            onTap: controller.simulateSlowNetwork,
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('应用信息', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildInfoItem('应用名称', EnvConfig.appName),
          _buildInfoItem('环境', EnvUtils.currentEnvName),
          _buildInfoItem('API地址', EnvConfig.apiBaseUrl),
          _buildInfoItem('是否调试模式', EnvConfig.isDebug.toString()),
          _buildInfoItem('是否生产环境', EnvConfig.isProduction.toString()),
        ],
      ),
    );
  }
  
  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
