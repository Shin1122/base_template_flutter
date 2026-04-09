import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../extensions/device_hardware/qr_scanner/qr_scanner_service.dart';
import '../../extensions/device_hardware/bluetooth/bluetooth_service.dart';
import '../../extensions/device_hardware/biometrics_auth/biometrics_auth_service.dart';
import '../../extensions/device_hardware/media_picker/media_picker_service.dart';

class DeviceHardwareDemoPage extends StatefulWidget {
  final int initialTab;
  const DeviceHardwareDemoPage({super.key, this.initialTab = 0});

  @override
  State<DeviceHardwareDemoPage> createState() => _DeviceHardwareDemoPageState();
}

class _DeviceHardwareDemoPageState extends State<DeviceHardwareDemoPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 4,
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
        title: const Text('设备硬件'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: '二维码扫描'),
            Tab(text: '蓝牙'),
            Tab(text: '生物识别'),
            Tab(text: '媒体选择器'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _QrScannerDemoTab(),
          _BluetoothDemoTab(),
          _BiometricsDemoTab(),
          _MediaPickerDemoTab(),
        ],
      ),
    );
  }
}

class _QrScannerDemoTab extends StatefulWidget {
  const _QrScannerDemoTab();

  @override
  State<_QrScannerDemoTab> createState() => _QrScannerDemoTabState();
}

class _QrScannerDemoTabState extends State<_QrScannerDemoTab> {
  final QrScannerController _scannerController = QrScannerController();
  bool _showScanner = false;
  String _lastResult = '';

  @override
  void dispose() {
    _scannerController.onClose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('二维码扫描', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持二维码和条形码扫描，手电筒控制。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        if (_showScanner)
          Container(
            height: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.black,
            ),
            clipBehavior: Clip.antiAlias,
            child: MobileScanner(
              controller: _scannerController.scannerController,
              onDetect: (capture) {
                final barcodes = capture.barcodes;
                if (barcodes.isNotEmpty) {
                  final value = barcodes.first.rawValue;
                  if (value != null) {
                    setState(() {
                      _lastResult = value;
                      _showScanner = false;
                    });
                    showToast('扫描结果: $value', context: context);
                  }
                }
              },
            ),
          )
        else
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Theme.of(context).disabledColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(CupertinoIcons.qrcode_viewfinder, size: 48),
                const SizedBox(height: 8),
                Text('点击下方按钮开始扫描', style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        const SizedBox(height: 16),
        if (_showScanner)
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _scannerController.toggleTorch(),
                  icon: const Icon(CupertinoIcons.lightbulb),
                  label: const Text('手电筒'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _showScanner = false),
                  icon: const Icon(CupertinoIcons.stop),
                  label: const Text('停止扫描'),
                ),
              ),
            ],
          )
        else
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                _scannerController.initScanner();
                setState(() => _showScanner = true);
              },
              icon: const Icon(CupertinoIcons.qrcode_viewfinder),
              label: const Text('开始扫描'),
            ),
          ),
        if (_lastResult.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('最近扫描结果', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SelectableText(_lastResult),
          ),
        ],
      ],
    );
  }
}

class _BluetoothDemoTab extends StatelessWidget {
  const _BluetoothDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('蓝牙', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('扫描附近蓝牙设备，查看连接状态。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              final btService = BluetoothService();
              await btService.checkAvailability();
              if (context.mounted) {
                showToast(
                  btService.isAvailable.value ? '蓝牙可用' : '蓝牙不可用',
                  context: context,
                );
              }
            },
            icon: const Icon(CupertinoIcons.bluetooth),
            label: const Text('检查蓝牙状态'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              try {
                final btService = BluetoothService();
                await btService.startScan();
                if (context.mounted) {
                  showToast('开始扫描蓝牙设备', context: context);
                }
              } catch (e) {
                if (context.mounted) {
                  showToast('扫描失败: $e', context: context);
                }
              }
            },
            icon: const Icon(CupertinoIcons.search),
            label: const Text('扫描设备'),
          ),
        ),
        const SizedBox(height: 16),
        Obx(() {
          final btService = BluetoothService();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                leading: Icon(
                  CupertinoIcons.bluetooth,
                  color: btService.isAvailable.value ? Colors.blue : Colors.grey,
                ),
                title: const Text('蓝牙状态'),
                subtitle: Text(btService.isAvailable.value ? '可用' : '不可用'),
              ),
              ListTile(
                leading: const Icon(CupertinoIcons.search),
                title: const Text('扫描状态'),
                subtitle: Text(btService.isScanning.value ? '扫描中...' : '未扫描'),
              ),
              if (btService.discoveredDevices.isNotEmpty) ...[
                const Divider(),
                Text('发现设备 (${btService.discoveredDevices.length})',
                    style: Theme.of(context).textTheme.titleSmall),
                ...btService.discoveredDevices.map((device) => ListTile(
                      leading: const Icon(CupertinoIcons.bluetooth),
                      title: Text(device.name.isNotEmpty ? device.name : '未知设备'),
                      subtitle: Text('ID: ${device.id}\nRSSI: ${device.rssi}'),
                    )),
              ],
            ],
          );
        }),
      ],
    );
  }
}

class _BiometricsDemoTab extends StatelessWidget {
  const _BiometricsDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('生物识别', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持指纹和面容识别认证。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              final authService = BiometricsAuthService();
              await authService.checkAvailability();
              if (context.mounted) {
                showToast(
                  authService.isAvailable.value ? '生物识别可用' : '生物识别不可用',
                  context: context,
                );
              }
            },
            icon: const Icon(CupertinoIcons.lock_shield),
            label: const Text('检查生物识别可用性'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              final authService = BiometricsAuthService();
              await authService.checkAvailability();
              if (!authService.isAvailable.value) {
                if (context.mounted) {
                  showToast('设备不支持生物识别', context: context);
                }
                return;
              }
              final result = await authService.authenticate(
                localizedReason: '请验证身份以继续',
              );
              if (context.mounted) {
                showToast(
                  result ? '认证成功' : '认证失败',
                  context: context,
                );
              }
            },
            icon: const Icon(CupertinoIcons.lock),
            label: const Text('发起生物识别认证'),
          ),
        ),
        const SizedBox(height: 16),
        Obx(() {
          final authService = BiometricsAuthService();
          String biometricTypeStr;
          switch (authService.biometricType.value) {
            case BiometricType.fingerprint:
              biometricTypeStr = '指纹识别';
            case BiometricType.face:
              biometricTypeStr = '面容识别';
            case BiometricType.none:
              biometricTypeStr = '不支持';
          }
          return Column(
            children: [
              ListTile(
                leading: Icon(
                  authService.isAvailable.value
                      ? CupertinoIcons.checkmark_shield
                      : CupertinoIcons.xmark_shield,
                  color: authService.isAvailable.value ? Colors.green : Colors.red,
                ),
                title: const Text('可用性'),
                subtitle: Text(authService.isAvailable.value ? '可用' : '不可用'),
              ),
              ListTile(
                leading: const Icon(CupertinoIcons.device_phone_portrait),
                title: const Text('识别类型'),
                subtitle: Text(biometricTypeStr),
              ),
            ],
          );
        }),
      ],
    );
  }
}

class _MediaPickerDemoTab extends StatelessWidget {
  const _MediaPickerDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('媒体选择器', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('从相册选择图片或拍照，支持裁剪。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        ListTile(
          leading: const Icon(CupertinoIcons.photo),
          title: const Text('从相册选择图片'),
          subtitle: const Text('打开系统相册选择图片'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () async {
            final picker = MediaPickerService();
            final file = await picker.pickImage(source: MediaSource.gallery);
            if (file != null && context.mounted) {
              showToast('已选择: ${file.path.split('/').last}', context: context);
            }
          },
        ),
        ListTile(
          leading: const Icon(CupertinoIcons.camera),
          title: const Text('拍照选择'),
          subtitle: const Text('打开相机拍照'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () async {
            final picker = MediaPickerService();
            final file = await picker.pickImage(source: MediaSource.camera);
            if (file != null && context.mounted) {
              showToast('已拍摄: ${file.path.split('/').last}', context: context);
            }
          },
        ),
        ListTile(
          leading: const Icon(CupertinoIcons.crop),
          title: const Text('选择并裁剪'),
          subtitle: const Text('选择图片后进行裁剪'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () async {
            final picker = MediaPickerService();
            final file = await picker.pickAndCropImage(
              source: MediaSource.gallery,
              cropStyle: ImageCropStyle.rectangle,
            );
            if (file != null && context.mounted) {
              showToast('已裁剪: ${file.path.split('/').last}', context: context);
            }
          },
        ),
        ListTile(
          leading: const Icon(CupertinoIcons.photo_on_rectangle),
          title: const Text('选择多张图片'),
          subtitle: const Text('批量选择图片'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () async {
            final picker = MediaPickerService();
            final files = await picker.pickMultiImages();
            if (files.isNotEmpty && context.mounted) {
              showToast('已选择 ${files.length} 张图片', context: context);
            }
          },
        ),
      ],
    );
  }
}
