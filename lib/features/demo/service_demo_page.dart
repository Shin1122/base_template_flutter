import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/services/network_service.dart';
import '../../core/services/cache_service.dart';
import '../../core/services/permission_service.dart';
import '../../core/services/global_controller.dart';
import '../../core/utils/date_utils.dart' as app_date;
import '../../core/utils/crypto_utils.dart';
import '../../core/utils/validators.dart';
import '../../core/theme/theme_controller.dart';

class ServiceDemoPage extends StatefulWidget {
  final int initialTab;
  const ServiceDemoPage({super.key, this.initialTab = 0});

  @override
  State<ServiceDemoPage> createState() => _ServiceDemoPageState();
}

class _ServiceDemoPageState extends State<ServiceDemoPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 5,
      vsync: this,
      initialIndex: widget.initialTab,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('基础服务'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: '网络状态'),
            Tab(text: '缓存服务'),
            Tab(text: '权限服务'),
            Tab(text: '工具类'),
            Tab(text: '主题切换'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _NetworkDemoTab(),
          _CacheDemoTab(),
          _PermissionDemoTab(),
          _UtilsDemoTab(),
          _ThemeDemoTab(),
        ],
      ),
    );
  }
}

class _NetworkDemoTab extends StatelessWidget {
  const _NetworkDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('网络状态监控', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('实时监控网络连接状态和连接类型。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        Obx(() {
          final status = NetworkService.to.status.value;
          final connectionType = NetworkService.to.connectionType.value;
          return Column(
            children: [
              ListTile(
                leading: Icon(
                  status == NetworkStatus.online ? CupertinoIcons.wifi : CupertinoIcons.wifi_slash,
                  color: status == NetworkStatus.online ? Colors.green : Colors.red,
                ),
                title: const Text('网络状态'),
                subtitle: Text(status == NetworkStatus.online ? '在线' : '离线'),
              ),
              ListTile(
                leading: const Icon(CupertinoIcons.antenna_radiowaves_left_right),
                title: const Text('连接类型'),
                subtitle: Text(NetworkService.to.connectionTypeString),
              ),
              ListTile(
                leading: Icon(CupertinoIcons.checkmark_circle,
                    color: NetworkService.to.isOnline ? Colors.green : Colors.red),
                title: const Text('是否在线'),
                subtitle: Text(NetworkService.to.isOnline ? '是' : '否'),
              ),
            ],
          );
        }),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              NetworkService.to.checkConnection();
              showToast('网络状态已刷新', context: context);
            },
            icon: const Icon(CupertinoIcons.refresh),
            label: const Text('刷新网络状态'),
          ),
        ),
      ],
    );
  }
}

class _CacheDemoTab extends StatelessWidget {
  const _CacheDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('缓存服务', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('基于 GetStorage 的数据缓存，支持过期时间管理。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              await CacheService.to.set('test_key', 'test_value', duration: const Duration(minutes: 5));
              if (context.mounted) {
                showToast('已缓存: test_key = test_value (5分钟过期)', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.arrow_down_doc),
            label: const Text('写入缓存 (带过期时间)'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              await CacheService.to.set('permanent_key', 'permanent_value');
              if (context.mounted) {
                showToast('已缓存: permanent_key = permanent_value (永不过期)', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.doc),
            label: const Text('写入缓存 (永不过期)'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              final value = CacheService.to.get<String>('test_key');
              if (context.mounted) {
                showToast('test_key: ${value ?? "null (已过期或不存在)"}', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.doc_text_search),
            label: const Text('读取 test_key'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              final value = CacheService.to.get<String>('permanent_key');
              if (context.mounted) {
                showToast('permanent_key: ${value ?? "null"}', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.doc_text_search),
            label: const Text('读取 permanent_key'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              final hasKey = CacheService.to.has('test_key');
              if (context.mounted) {
                showToast('test_key 存在: $hasKey', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.search),
            label: const Text('检查 test_key 是否存在'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () async {
              await CacheService.to.remove('test_key');
              if (context.mounted) {
                showToast('test_key 已删除', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.trash),
            label: const Text('删除 test_key'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () async {
              await CacheService.to.clear();
              if (context.mounted) {
                showToast('所有缓存已清除', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.trash),
            label: const Text('清除所有缓存'),
          ),
        ),
      ],
    );
  }
}

class _PermissionDemoTab extends StatelessWidget {
  const _PermissionDemoTab();

  @override
  Widget build(BuildContext context) {
    final permissions = [
      {'name': '相机', 'icon': CupertinoIcons.camera, 'permission': Permission.camera},
      {'name': '相册', 'icon': CupertinoIcons.photo, 'permission': Permission.photos},
      {'name': '存储', 'icon': CupertinoIcons.folder, 'permission': Permission.storage},
      {'name': '位置', 'icon': CupertinoIcons.location, 'permission': Permission.location},
      {'name': '麦克风', 'icon': CupertinoIcons.mic, 'permission': Permission.microphone},
      {'name': '通知', 'icon': CupertinoIcons.bell, 'permission': Permission.notification},
      {'name': '通讯录', 'icon': CupertinoIcons.person_2, 'permission': Permission.contacts},
      {'name': '日历', 'icon': CupertinoIcons.calendar, 'permission': Permission.calendar},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('权限服务', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('请求和检查系统权限。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        ...permissions.map((p) => _PermissionItem(
              name: p['name'] as String,
              icon: p['icon'] as IconData,
              permission: p['permission'] as Permission,
            )),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              final opened = await PermissionService.to.openSettings();
              if (context.mounted) {
                showToast(opened ? '已打开设置' : '无法打开设置', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.settings),
            label: const Text('打开应用设置'),
          ),
        ),
      ],
    );
  }
}

class _PermissionItem extends StatefulWidget {
  final String name;
  final IconData icon;
  final Permission permission;

  const _PermissionItem({
    required this.name,
    required this.icon,
    required this.permission,
  });

  @override
  State<_PermissionItem> createState() => _PermissionItemState();
}

class _PermissionItemState extends State<_PermissionItem> {
  PermissionStatus? _status;

  @override
  void initState() {
    super.initState();
    _checkStatus();
  }

  Future<void> _checkStatus() async {
    final status = await PermissionService.to.getStatus(widget.permission);
    if (mounted) {
      setState(() => _status = status);
    }
  }

  @override
  Widget build(BuildContext context) {
    String statusText;
    Color statusColor;
    switch (_status) {
      case PermissionStatus.granted:
        statusText = '已授权';
        statusColor = Colors.green;
      case PermissionStatus.denied:
        statusText = '已拒绝';
        statusColor = Colors.red;
      case PermissionStatus.permanentlyDenied:
        statusText = '永久拒绝';
        statusColor = Colors.red;
      case PermissionStatus.restricted:
        statusText = '受限';
        statusColor = Colors.orange;
      case PermissionStatus.limited:
        statusText = '有限授权';
        statusColor = Colors.orange;
      case PermissionStatus.provisional:
        statusText = '临时授权';
        statusColor = Colors.orange;
      default:
        statusText = '未知';
        statusColor = Colors.grey;
    }

    return ListTile(
      leading: Icon(widget.icon),
      title: Text(widget.name),
      subtitle: Text(statusText),
      trailing: _status != PermissionStatus.granted
          ? TextButton(
              onPressed: () async {
                final granted = await PermissionService.to.request(widget.permission);
                if (context.mounted) {
                  showToast(granted ? '${widget.name}已授权' : '${widget.name}授权被拒绝', context: context);
                }
                _checkStatus();
              },
              child: const Text('请求'),
            )
          : Icon(CupertinoIcons.checkmark_circle, color: statusColor),
    );
  }
}

class _UtilsDemoTab extends StatelessWidget {
  const _UtilsDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('日期工具', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        _buildInfoRow(context, '当前时间', app_date.DateUtils.formatDateTime(DateTime.now())),
        _buildInfoRow(context, '格式化日期', app_date.DateUtils.formatDate(DateTime.now())),
        _buildInfoRow(context, '格式化时间', app_date.DateUtils.formatTime(DateTime.now())),
        _buildInfoRow(context, '时间差', app_date.DateUtils.timeAgo(DateTime.now().subtract(const Duration(hours: 3)))),
        const SizedBox(height: 16),
        Text('加密工具', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        _buildInfoRow(context, 'MD5', CryptoUtils.md5Hash('Hello World')),
        _buildInfoRow(context, 'SHA256', CryptoUtils.sha256Hash('Hello World')),
        _buildInfoRow(context, 'Base64 编码', CryptoUtils.base64Encode('Hello World')),
        const SizedBox(height: 16),
        Text('校验工具', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        _buildInfoRow(context, '邮箱校验', Validators.email('test@example.com')?.toString() ?? '通过'),
        _buildInfoRow(context, '邮箱校验(错误)', Validators.email('invalid')?.toString() ?? '通过'),
        _buildInfoRow(context, '手机号校验', Validators.phone('13800138000')?.toString() ?? '通过'),
        _buildInfoRow(context, 'URL校验', Validators.url('https://example.com')?.toString() ?? '通过'),
        _buildInfoRow(context, '必填校验(空)', Validators.required('')?.toString() ?? '通过'),
        _buildInfoRow(context, '用户名校验', Validators.username('john_doe')?.toString() ?? '通过'),
      ],
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(label, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeDemoTab extends StatelessWidget {
  const _ThemeDemoTab();

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('主题切换', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('切换亮色/暗色主题，设置会自动保存。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        Obx(() => SwitchListTile(
              title: const Text('暗色模式'),
              subtitle: Text(themeController.isDarkMode ? '当前: 暗色' : '当前: 亮色'),
              value: themeController.isDarkMode,
              onChanged: (v) => themeController.toggleTheme(),
            )),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => themeController.toggleTheme(),
            icon: const Icon(CupertinoIcons.paintbrush),
            label: const Text('切换主题'),
          ),
        ),
        const SizedBox(height: 16),
        Text('当前主题预览', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('标题文字', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text('正文文字', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 8),
                Text('辅助文字', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 16),
                Row(
                  children: [
                    ElevatedButton(onPressed: () {}, child: const Text('按钮')),
                    const SizedBox(width: 12),
                    OutlinedButton(onPressed: () {}, child: const Text('边框按钮')),
                    const SizedBox(width: 12),
                    TextButton(onPressed: () {}, child: const Text('文字按钮')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
