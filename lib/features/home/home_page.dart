import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../extensions/developer_tools/debug_panel/debug_panel_service.dart';
import '../demo/media_demo_page.dart';
import '../demo/device_hardware_demo_page.dart';
import '../demo/service_demo_page.dart';
import '../demo/i18n_demo_page.dart';
import '../demo/other_demo_page.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }
}

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => CupertinoTabScaffold(
          tabBar: CupertinoTabBar(
            items: const [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.house),
                activeIcon: Icon(CupertinoIcons.house_fill),
                label: '首页',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person),
                activeIcon: Icon(CupertinoIcons.person_fill),
                label: '我的',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.settings),
                activeIcon: Icon(CupertinoIcons.settings_solid),
                label: '设置',
              ),
            ],
            currentIndex: controller.currentIndex.value,
            onTap: controller.changePage,
          ),
          tabBuilder: (context, index) {
            switch (index) {
              case 0:
                return const DemoHomePage();
              case 1:
                return const _EmptyTabPage(title: '我的');
              case 2:
                return const _EmptyTabPage(title: '设置');
              default:
                return const DemoHomePage();
            }
          },
        ));
  }
}

class _EmptyTabPage extends StatelessWidget {
  final String title;
  const _EmptyTabPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(CupertinoIcons.doc_text, size: 48, color: Theme.of(context).disabledColor),
            const SizedBox(height: 16),
            Text('暂无内容', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

class DemoHomePage extends StatelessWidget {
  const DemoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Base Template Demo')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _buildSection(context, '媒体功能', [
            _DemoItem(
              icon: CupertinoIcons.camera,
              title: '相机 / 视频',
              subtitle: '拍照、录像、前后切换、闪光灯',
              page: () => const MediaDemoPage(initialTab: 0),
            ),
            _DemoItem(
              icon: CupertinoIcons.mic,
              title: '录音',
              subtitle: '录制、暂停、恢复、格式选择',
              page: () => const MediaDemoPage(initialTab: 1),
            ),
            _DemoItem(
              icon: CupertinoIcons.music_note,
              title: '音频播放',
              subtitle: '播放、暂停、进度、音量',
              page: () => const MediaDemoPage(initialTab: 2),
            ),
            _DemoItem(
              icon: CupertinoIcons.play_rectangle,
              title: '视频播放',
              subtitle: '网络视频、本地视频、控制',
              page: () => const MediaDemoPage(initialTab: 3),
            ),
            _DemoItem(
              icon: CupertinoIcons.photo,
              title: '图片查看',
              subtitle: '缩放、滑动浏览、全屏',
              page: () => const MediaDemoPage(initialTab: 4),
            ),
          ]),
          _buildSection(context, '设备硬件', [
            _DemoItem(
              icon: CupertinoIcons.qrcode_viewfinder,
              title: '二维码扫描',
              subtitle: '扫码、条形码、手电筒',
              page: () => const DeviceHardwareDemoPage(initialTab: 0),
            ),
            _DemoItem(
              icon: CupertinoIcons.bluetooth,
              title: '蓝牙',
              subtitle: '扫描、连接、设备管理',
              page: () => const DeviceHardwareDemoPage(initialTab: 1),
            ),
            _DemoItem(
              icon: CupertinoIcons.lock_shield,
              title: '生物识别',
              subtitle: '指纹、面容认证',
              page: () => const DeviceHardwareDemoPage(initialTab: 2),
            ),
            _DemoItem(
              icon: CupertinoIcons.photo_on_rectangle,
              title: '媒体选择器',
              subtitle: '相册选择、拍照、裁剪',
              page: () => const DeviceHardwareDemoPage(initialTab: 3),
            ),
          ]),
          _buildSection(context, '基础服务', [
            _DemoItem(
              icon: CupertinoIcons.wifi,
              title: '网络状态',
              subtitle: '在线/离线监控、连接类型',
              page: () => const ServiceDemoPage(initialTab: 0),
            ),
            _DemoItem(
              icon: CupertinoIcons.archivebox,
              title: '缓存服务',
              subtitle: '读写缓存、过期管理',
              page: () => const ServiceDemoPage(initialTab: 1),
            ),
            _DemoItem(
              icon: CupertinoIcons.shield,
              title: '权限服务',
              subtitle: '相机、存储、位置等权限',
              page: () => const ServiceDemoPage(initialTab: 2),
            ),
            _DemoItem(
              icon: CupertinoIcons.globe,
              title: '国际化',
              subtitle: '25种语言切换、实时翻译',
              page: () => const I18nDemoPage(),
            ),
            _DemoItem(
              icon: CupertinoIcons.wrench,
              title: '工具类',
              subtitle: '日期格式化、加密、校验',
              page: () => const ServiceDemoPage(initialTab: 3),
            ),
            _DemoItem(
              icon: CupertinoIcons.paintbrush,
              title: '主题切换',
              subtitle: '亮色/暗色主题',
              page: () => const ServiceDemoPage(initialTab: 4),
            ),
          ]),
          _buildSection(context, '其他功能', [
            _DemoItem(
              icon: CupertinoIcons.share,
              title: '分享',
              subtitle: '系统分享、微信、QQ',
              page: () => const OtherDemoPage(initialTab: 0),
            ),
            _DemoItem(
              icon: CupertinoIcons.qrcode,
              title: '二维码生成',
              subtitle: '自定义颜色、Logo、容错',
              page: () => const OtherDemoPage(initialTab: 1),
            ),
            _DemoItem(
              icon: CupertinoIcons.arrow_down_doc,
              title: '文件下载',
              subtitle: '断点续传、进度、并发',
              page: () => const OtherDemoPage(initialTab: 2),
            ),
            _DemoItem(
              icon: CupertinoIcons.arrow_down_circle,
              title: '图片压缩',
              subtitle: '质量压缩、尺寸压缩',
              page: () => const OtherDemoPage(initialTab: 3),
            ),
            _DemoItem(
              icon: CupertinoIcons.doc_richtext,
              title: 'PDF 查看',
              subtitle: '本地/网络PDF预览',
              page: () => const OtherDemoPage(initialTab: 4),
            ),
            _DemoItem(
              icon: CupertinoIcons.location,
              title: '定位 / 地图',
              subtitle: 'GPS定位、逆地理编码',
              page: () => const OtherDemoPage(initialTab: 5),
            ),
            _DemoItem(
              icon: CupertinoIcons.bell,
              title: '推送通知',
              subtitle: '远程推送、本地通知',
              page: () => const OtherDemoPage(initialTab: 6),
            ),
          ]),
          _buildSection(context, '调试', [
            _DemoItem(
              icon: CupertinoIcons.antenna_radiowaves_left_right,
              title: '调试面板',
              subtitle: '网络日志、性能监控',
              page: null,
              onTap: () => DebugPanelService.show(),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<_DemoItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).disabledColor,
                ),
          ),
        ),
        ...items.map((item) => _buildDemoItem(context, item)),
      ],
    );
  }

  Widget _buildDemoItem(BuildContext context, _DemoItem item) {
    return ListTile(
      leading: Icon(item.icon),
      title: Text(item.title),
      subtitle: Text(item.subtitle, style: Theme.of(context).textTheme.bodySmall),
      trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
      onTap: item.onTap ?? () => Get.to(item.page!),
    );
  }
}

class _DemoItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget Function()? page;
  final VoidCallback? onTap;

  const _DemoItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.page,
    this.onTap,
  });
}
