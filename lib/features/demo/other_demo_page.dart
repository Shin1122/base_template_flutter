import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import '../../extensions/share/share_service.dart';
import '../../extensions/qrcode_generator/qrcode_generator_service.dart';
import '../../extensions/file_downloader/file_download_service.dart';
import '../../extensions/image_compressor/image_compressor_service.dart';
import '../../extensions/pdf_viewer/pdf_service.dart';
import '../../extensions/location/map_service.dart';
import '../../extensions/push_notification/push_notification_service.dart';
import '../../extensions/device_hardware/media_picker/media_picker_service.dart';

class OtherDemoPage extends StatefulWidget {
  final int initialTab;
  const OtherDemoPage({super.key, this.initialTab = 0});

  @override
  State<OtherDemoPage> createState() => _OtherDemoPageState();
}

class _OtherDemoPageState extends State<OtherDemoPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 7,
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
        title: const Text('其他功能'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          tabs: const [
            Tab(text: '分享'),
            Tab(text: '二维码生成'),
            Tab(text: '文件下载'),
            Tab(text: '图片压缩'),
            Tab(text: 'PDF'),
            Tab(text: '定位'),
            Tab(text: '推送通知'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _ShareDemoTab(),
          _QrCodeGeneratorDemoTab(),
          _FileDownloadDemoTab(),
          _ImageCompressorDemoTab(),
          _PdfDemoTab(),
          _LocationDemoTab(),
          _PushNotificationDemoTab(),
        ],
      ),
    );
  }
}

class _ShareDemoTab extends StatelessWidget {
  const _ShareDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('分享功能', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持系统分享、微信、QQ等平台分享。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (!Get.isRegistered<ShareService>()) {
                Get.put(ShareService());
              }
              final result = await ShareService.to.share(
                const ShareContent(
                  title: 'Base Template',
                  text: '这是一个 Flutter 基础模板项目',
                  url: 'https://github.com',
                ),
                platform: SharePlatform.system,
              );
              if (context.mounted) {
                showToast(result ? '分享成功' : '分享取消', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.share),
            label: const Text('系统分享'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (!Get.isRegistered<ShareService>()) {
                Get.put(ShareService());
              }
              final result = await ShareService.to.share(
                const ShareContent(
                  title: '分享图片',
                  text: '这是一张图片',
                ),
                platform: SharePlatform.copyLink,
              );
              if (context.mounted) {
                showToast(result ? '已复制' : '复制失败', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.doc_on_doc),
            label: const Text('复制链接'),
          ),
        ),
      ],
    );
  }
}

class _QrCodeGeneratorDemoTab extends StatefulWidget {
  const _QrCodeGeneratorDemoTab();

  @override
  State<_QrCodeGeneratorDemoTab> createState() => _QrCodeGeneratorDemoTabState();
}

class _QrCodeGeneratorDemoTabState extends State<_QrCodeGeneratorDemoTab> {
  final _textController = TextEditingController(text: 'https://github.com');
  Color _fgColor = Colors.black;
  Color _bgColor = Colors.white;
  double _size = 200;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('二维码生成', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('自定义颜色、大小、容错等级。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        TextField(
          controller: _textController,
          decoration: const InputDecoration(
            labelText: '二维码内容',
            border: OutlineInputBorder(),
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ListTile(
                title: const Text('前景色'),
                leading: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _fgColor,
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                onTap: () async {
                  final color = await showDialog<Color>(
                    context: context,
                    builder: (context) => _ColorPickerDialog(initialColor: _fgColor),
                  );
                  if (color != null) setState(() => _fgColor = color);
                },
              ),
            ),
            Expanded(
              child: ListTile(
                title: const Text('背景色'),
                leading: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _bgColor,
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                onTap: () async {
                  final color = await showDialog<Color>(
                    context: context,
                    builder: (context) => _ColorPickerDialog(initialColor: _bgColor),
                  );
                  if (color != null) setState(() => _bgColor = color);
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Center(
          child: QrCodeGenerator.generate(
            QrCodeData(
              data: _textController.text.isEmpty ? ' ' : _textController.text,
              size: _size.toInt(),
              foregroundColor: _fgColor,
              backgroundColor: _bgColor,
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              final bytes = await QrCodeGenerator.generateToBytes(
                QrCodeData(
                  data: _textController.text.isEmpty ? ' ' : _textController.text,
                  size: 400,
                  foregroundColor: _fgColor,
                  backgroundColor: _bgColor,
                ),
              );
              if (bytes != null && context.mounted) {
                showToast('二维码已生成 (${bytes.length} bytes)', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.arrow_down_doc),
            label: const Text('导出二维码图片'),
          ),
        ),
      ],
    );
  }
}

class _ColorPickerDialog extends StatelessWidget {
  final Color initialColor;
  const _ColorPickerDialog({required this.initialColor});

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.black, Colors.white, Colors.red, Colors.green, Colors.blue,
      Colors.orange, Colors.purple, Colors.pink, Colors.teal, Colors.brown,
    ];
    return AlertDialog(
      title: const Text('选择颜色'),
      content: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: colors.map((color) => GestureDetector(
          onTap: () => Navigator.pop(context, color),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              border: Border.all(),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        )).toList(),
      ),
    );
  }
}

class _FileDownloadDemoTab extends StatefulWidget {
  const _FileDownloadDemoTab();

  @override
  State<_FileDownloadDemoTab> createState() => _FileDownloadDemoTabState();
}

class _FileDownloadDemoTabState extends State<_FileDownloadDemoTab> {
  final _urlController = TextEditingController(
    text: 'https://speed.hetzner.de/100MB.bin',
  );

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('文件下载', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持断点续传、进度监控、并发控制。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        TextField(
          controller: _urlController,
          decoration: const InputDecoration(
            labelText: '下载 URL',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (_urlController.text.isEmpty) {
                showToast('请输入下载URL', context: context);
                return;
              }
              if (!Get.isRegistered<FileDownloadService>()) {
                Get.put(FileDownloadService());
              }
              final downloadService = FileDownloadService.to;
              final fileName = _urlController.text.split('/').last;
              try {
                final task = await downloadService.download(
                  url: _urlController.text,
                  fileName: fileName,
                );
                if (task != null && context.mounted) {
                  showToast('下载任务已创建: ${task.id}', context: context);
                }
              } catch (e) {
                if (context.mounted) {
                  showToast('下载失败: $e', context: context);
                }
              }
            },
            icon: const Icon(CupertinoIcons.arrow_down),
            label: const Text('开始下载'),
          ),
        ),
        const SizedBox(height: 16),
        Obx(() {
          if (!Get.isRegistered<FileDownloadService>()) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(CupertinoIcons.arrow_down_doc, size: 48),
                    SizedBox(height: 8),
                    Text('暂无下载任务'),
                  ],
                ),
              ),
            );
          }
          final downloadService = FileDownloadService.to;
          final tasks = downloadService.tasks.values.toList();
          if (tasks.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(CupertinoIcons.arrow_down_doc, size: 48),
                    SizedBox(height: 8),
                    Text('暂无下载任务'),
                  ],
                ),
              ),
            );
          }
          return Column(
            children: tasks.map((task) => Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            task.url.split('/').last,
                            style: Theme.of(context).textTheme.bodyMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          '${(task.progress * 100).toStringAsFixed(1)}%',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(value: task.progress),
                    const SizedBox(height: 4),
                    Text(
                      '状态: ${task.status.name}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            )).toList(),
          );
        }),
      ],
    );
  }
}

class _ImageCompressorDemoTab extends StatelessWidget {
  const _ImageCompressorDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('图片压缩', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持质量压缩和尺寸压缩。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        ListTile(
          leading: const Icon(CupertinoIcons.photo),
          title: const Text('选择图片并压缩'),
          subtitle: const Text('从相册选择图片后进行压缩'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () async {
            if (!Get.isRegistered<MediaPickerService>()) {
              Get.put(MediaPickerService());
            }
            final picker = Get.find<MediaPickerService>();
            final file = await picker.pickImage(source: MediaSource.gallery);
            if (file == null) return;
            final compressed = await ImageCompressor.compressImage(file, quality: 50);
            if (compressed != null && context.mounted) {
              final originalSize = file.lengthSync() / 1024;
              final compressedSize = compressed.lengthSync() / 1024;
              showToast(
                '原始: ${originalSize.toStringAsFixed(1)}KB → 压缩后: ${compressedSize.toStringAsFixed(1)}KB',
                context: context,
              );
            }
          },
        ),
      ],
    );
  }
}

class _PdfDemoTab extends StatelessWidget {
  const _PdfDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('PDF 查看', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持本地和网络 PDF 文件预览。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              Get.to(() => PdfViewerPage(
                filePath: '',
                url: 'https://www.africau.edu/images/default/sample.pdf',
                title: '示例 PDF',
              ));
            },
            icon: const Icon(CupertinoIcons.doc_richtext),
            label: const Text('打开网络 PDF'),
          ),
        ),
      ],
    );
  }
}

class _LocationDemoTab extends StatelessWidget {
  const _LocationDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('定位 / 地图', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('GPS 定位、逆地理编码。需要配置地图 SDK。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (!Get.isRegistered<MapService>()) {
                Get.put(MapService());
              }
              final mapService = MapService.to;
              await mapService.init(apiKey: 'YOUR_API_KEY');
              showToast('地图服务已初始化（需要配置有效 API Key）', context: context);
            },
            icon: const Icon(CupertinoIcons.location),
            label: const Text('初始化地图服务'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (!Get.isRegistered<MapService>()) {
                Get.put(MapService());
              }
              final mapService = MapService.to;
              try {
                final location = await mapService.getCurrentLocation();
                if (location != null && context.mounted) {
                  showToast(
                    '纬度: ${location.latitude}, 经度: ${location.longitude}',
                    context: context,
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  showToast('定位失败: $e', context: context);
                }
              }
            },
            icon: const Icon(CupertinoIcons.location_solid),
            label: const Text('获取当前位置'),
          ),
        ),
        Obx(() {
          if (!Get.isRegistered<MapService>()) {
            return const SizedBox.shrink();
          }
          final mapService = MapService.to;
          final location = mapService.currentLocation.value;
          if (location == null) {
            return const SizedBox.shrink();
          }
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('当前位置', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Text('纬度: ${location.latitude}'),
                  Text('经度: ${location.longitude}'),
                  if (location.address != null) Text('地址: ${location.address}'),
                  if (location.city != null) Text('城市: ${location.city}'),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _PushNotificationDemoTab extends StatelessWidget {
  const _PushNotificationDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('推送通知', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('远程推送和本地通知。需要配置推送服务。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (!Get.isRegistered<PushNotificationService>()) {
                Get.put(PushNotificationService());
              }
              final pushService = PushNotificationService.to;
              await pushService.init();
              showToast('推送服务已初始化', context: context);
            },
            icon: const Icon(CupertinoIcons.bell),
            label: const Text('初始化推送服务'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (!Get.isRegistered<PushNotificationService>()) {
                Get.put(PushNotificationService());
              }
              final pushService = PushNotificationService.to;
              final granted = await pushService.requestPermission();
              if (context.mounted) {
                showToast(granted ? '通知权限已授权' : '通知权限被拒绝', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.shield),
            label: const Text('请求通知权限'),
          ),
        ),
        Obx(() {
          if (!Get.isRegistered<PushNotificationService>()) {
            return const SizedBox.shrink();
          }
          final pushService = PushNotificationService.to;
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('推送服务状态', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 8),
                  Text('已初始化: ${pushService.isInitialized.value}'),
                  Text('有权限: ${pushService.hasPermission.value}'),
                  if (pushService.token.value.isNotEmpty)
                    SelectableText('Token: ${pushService.token.value}'),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
