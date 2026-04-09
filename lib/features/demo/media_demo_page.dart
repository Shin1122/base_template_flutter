import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:chewie/chewie.dart';
import '../../extensions/device_hardware/camera/camera_service.dart';
import '../../extensions/device_hardware/audio_recorder/audio_recorder_service.dart';
import '../../extensions/multimedia/audio_player/audio_player_service.dart';
import '../../extensions/multimedia/video_player/video_player_service.dart';
import '../../extensions/multimedia/image_viewer/image_viewer_service.dart';
import '../../widgets/camera_view_widget.dart';
import '../../widgets/audio_recorder_widget.dart';
import 'camera_demo_page.dart';

class MediaDemoPage extends StatefulWidget {
  final int initialTab;
  const MediaDemoPage({super.key, this.initialTab = 0});

  @override
  State<MediaDemoPage> createState() => _MediaDemoPageState();
}

class _MediaDemoPageState extends State<MediaDemoPage>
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
        title: const Text('媒体功能'),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: '相机'),
            Tab(text: '录音'),
            Tab(text: '音频播放'),
            Tab(text: '视频播放'),
            Tab(text: '图片查看'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _CameraDemoTab(),
          _AudioRecorderDemoTab(),
          _AudioPlayerDemoTab(),
          _VideoPlayerDemoTab(),
          _ImageViewerDemoTab(),
        ],
      ),
    );
  }
}

class _CameraDemoTab extends StatelessWidget {
  const _CameraDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('相机功能', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持拍照和视频录制，前后摄像头切换，闪光灯控制。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        ListTile(
          leading: const Icon(CupertinoIcons.camera),
          title: const Text('打开相机拍照'),
          subtitle: const Text('启动相机并拍摄照片'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () => Get.to(() => const CameraDemoPage(initialMode: CameraMode.photo)),
        ),
        ListTile(
          leading: const Icon(CupertinoIcons.videocam),
          title: const Text('打开视频录制'),
          subtitle: const Text('启动相机并录制视频'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () => Get.to(() => const CameraDemoPage(initialMode: CameraMode.video)),
        ),
        const Divider(),
        Text('相机服务状态', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Obx(() {
          final initialized = CameraService.to.isInitialized.value;
          return ListTile(
            leading: Icon(initialized ? CupertinoIcons.checkmark_circle : CupertinoIcons.xmark_circle,
                color: initialized ? Colors.green : Colors.red),
            title: Text(initialized ? '相机已初始化' : '相机未初始化'),
            subtitle: Text('模式: ${CameraService.to.currentMode.value == CameraMode.photo ? "拍照" : "录像"}'),
          );
        }),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              try {
                if (!CameraService.to.isInitialized.value) {
                  await CameraService.to.initialize();
                }
                if (context.mounted) {
                  showToast('相机初始化成功', context: context);
                }
              } catch (e) {
                if (context.mounted) {
                  showToast('相机初始化失败: $e', context: context);
                }
              }
            },
            icon: const Icon(CupertinoIcons.refresh),
            label: const Text('初始化相机'),
          ),
        ),
      ],
    );
  }
}

class _AudioRecorderDemoTab extends StatelessWidget {
  const _AudioRecorderDemoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('录音功能', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持录音开始/停止/暂停/恢复，可选音频格式和质量。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: AudioRecorderView(
              onRecordingComplete: (file) {
                showToast('录音完成: ${file.path.split('/').last}', context: context);
              },
              showQualitySelector: true,
              showFormatSelector: true,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('录音服务状态', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Obx(() {
          final isRecording = AudioRecorderService.to.isRecording.value;
          final isPaused = AudioRecorderService.to.isPaused.value;
          final duration = AudioRecorderService.to.formattedDuration.value;
          final format = AudioRecorderService.to.currentFormat.value.name.toUpperCase();
          final quality = AudioRecorderService.to.currentQuality.value;
          String qualityLabel;
          switch (quality) {
            case RecordingQuality.low:
              qualityLabel = '低 (22kHz)';
            case RecordingQuality.medium:
              qualityLabel = '中 (44kHz)';
            case RecordingQuality.high:
              qualityLabel = '高 (48kHz)';
          }
          return Column(
            children: [
              ListTile(
                leading: Icon(
                  isRecording
                      ? (isPaused ? CupertinoIcons.pause_circle : CupertinoIcons.mic)
                      : CupertinoIcons.mic_off,
                  color: isRecording ? Colors.red : null,
                ),
                title: Text(isRecording ? (isPaused ? '已暂停' : '录音中...') : '未录音'),
                subtitle: Text('时长: $duration'),
              ),
              ListTile(
                leading: const Icon(CupertinoIcons.doc),
                title: const Text('格式 / 质量'),
                subtitle: Text('$format / $qualityLabel'),
              ),
            ],
          );
        }),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              final hasPermission = await AudioRecorderService.to.checkPermission();
              if (context.mounted) {
                showToast(hasPermission ? '录音权限已授权' : '录音权限未授权', context: context);
              }
            },
            icon: const Icon(CupertinoIcons.shield),
            label: const Text('检查录音权限'),
          ),
        ),
      ],
    );
  }
}

class _AudioPlayerDemoTab extends StatefulWidget {
  const _AudioPlayerDemoTab();

  @override
  State<_AudioPlayerDemoTab> createState() => _AudioPlayerDemoTabState();
}

class _AudioPlayerDemoTabState extends State<_AudioPlayerDemoTab> {
  final AudioPlayerService _playerService = AudioPlayerService();
  String _url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3';
  bool _isPlaying = false;
  bool _isLoaded = false;

  @override
  void dispose() {
    _playerService.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('音频播放', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持网络音频和本地文件播放，控制播放进度和音量。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        TextField(
          decoration: const InputDecoration(
            labelText: '音频 URL',
            border: OutlineInputBorder(),
            hintText: '输入音频URL',
          ),
          controller: TextEditingController(text: _url),
          onChanged: (v) => _url = v,
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () async {
              try {
                await _playerService.setUrl(_url);
                setState(() => _isLoaded = true);
                if (context.mounted) {
                  showToast('音频加载成功', context: context);
                }
              } catch (e) {
                if (context.mounted) {
                  showToast('加载失败: $e', context: context);
                }
              }
            },
            icon: const Icon(CupertinoIcons.arrow_down),
            label: const Text('加载音频'),
          ),
        ),
        const SizedBox(height: 16),
        if (_isLoaded) ...[
          Obx(() {
            final position = _playerService.position.value;
            final duration = _playerService.duration.value;
            return Column(
              children: [
                LinearProgressIndicator(
                  value: duration.inMilliseconds > 0
                      ? position.inMilliseconds / duration.inMilliseconds
                      : 0,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(_formatDuration(position), style: Theme.of(context).textTheme.bodySmall),
                    Text(_formatDuration(duration), style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ],
            );
          }),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () => _playerService.seek(Duration.zero),
                icon: const Icon(CupertinoIcons.backward_end),
              ),
              const SizedBox(width: 16),
              IconButton.filled(
                onPressed: () async {
                  if (_isPlaying) {
                    await _playerService.pause();
                  } else {
                    await _playerService.play();
                  }
                  setState(() => _isPlaying = !_isPlaying);
                },
                icon: Icon(_isPlaying ? CupertinoIcons.pause : CupertinoIcons.play),
                iconSize: 32,
              ),
              const SizedBox(width: 16),
              IconButton(
                onPressed: () async {
                  await _playerService.stop();
                  setState(() => _isPlaying = false);
                },
                icon: const Icon(CupertinoIcons.stop),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Obx(() {
            final volume = _playerService.volume.value;
            return Row(
              children: [
                const Icon(CupertinoIcons.volume_off),
                Expanded(
                  child: Slider(
                    value: volume,
                    onChanged: (v) => _playerService.setVolume(v),
                  ),
                ),
                const Icon(CupertinoIcons.volume_up),
              ],
            );
          }),
          Obx(() {
            final speed = _playerService.speed.value;
            return Row(
              children: [
                const Text('倍速'),
                Expanded(
                  child: Slider(
                    value: speed,
                    min: 0.25,
                    max: 3.0,
                    divisions: 11,
                    label: '${speed.toStringAsFixed(2)}x',
                    onChanged: (v) => _playerService.setSpeed(v),
                  ),
                ),
                Text('${speed.toStringAsFixed(2)}x'),
              ],
            );
          }),
        ],
      ],
    );
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

class _VideoPlayerDemoTab extends StatefulWidget {
  const _VideoPlayerDemoTab();

  @override
  State<_VideoPlayerDemoTab> createState() => _VideoPlayerDemoTabState();
}

class _VideoPlayerDemoTabState extends State<_VideoPlayerDemoTab> {
  final VideoPlayerService _videoService = VideoPlayerService();
  final String _videoUrl = 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4';
  ChewieController? _chewieController;
  bool _isLoading = false;

  @override
  void dispose() {
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
    children: [
        Text('视频播放', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持网络视频和本地视频播放，使用 Chewie 提供控制界面。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        if (_isLoading)
          const Center(child: CupertinoActivityIndicator())
        else if (_chewieController != null)
          AspectRatio(
            aspectRatio: 16 / 9,
            child: _buildVideoPlayer(),
          )
        else
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: Theme.of(context).disabledColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.play_rectangle, size: 48),
                  SizedBox(height: 8),
                  Text('点击下方按钮加载视频'),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _loadVideo,
            icon: const Icon(CupertinoIcons.play),
            label: const Text('加载示例视频'),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              _chewieController?.dispose();
              setState(() => _chewieController = null);
              showToast('视频已释放', context: context);
            },
            icon: const Icon(CupertinoIcons.stop),
            label: const Text('释放视频'),
          ),
        ),
      ],
    );
  }

  Widget _buildVideoPlayer() {
    try {
      final controller = _chewieController;
      if (controller != null) {
        return Container();
      }
    } catch (_) {}
    return Container();
  }

  Future<void> _loadVideo() async {
    setState(() => _isLoading = true);
    try {
      final controller = await _videoService.initializePlayer(
        _videoUrl,
        autoPlay: true,
        aspectRatio: 16 / 9,
      );
      setState(() {
        _chewieController = controller;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (context.mounted) {
        showToast('视频加载失败: $e', context: context);
      }
    }
  }
}

class _ImageViewerDemoTab extends StatelessWidget {
  _ImageViewerDemoTab();

  final _imageViewer = ImageViewerService();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('图片查看', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text('支持图片缩放、滑动浏览、全屏查看。', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 16),
        ListTile(
          leading: const Icon(CupertinoIcons.photo),
          title: const Text('查看单张图片'),
          subtitle: const Text('缩放、拖拽查看网络图片'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () {
            _imageViewer.showImage(
              'https://picsum.photos/800/600',
              title: '示例图片',
            );
          },
        ),
        ListTile(
          leading: const Icon(CupertinoIcons.photo_on_rectangle),
          title: const Text('查看图片画廊'),
          subtitle: const Text('左右滑动浏览多张图片'),
          trailing: const Icon(CupertinoIcons.chevron_right, size: 16),
          onTap: () {
            _imageViewer.showImages(
              [
                'https://picsum.photos/800/600?random=1',
                'https://picsum.photos/800/600?random=2',
                'https://picsum.photos/800/600?random=3',
                'https://picsum.photos/800/600?random=4',
              ],
              title: '图片画廊',
            );
          },
        ),
        const Divider(),
        Text('示例图片', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          children: List.generate(4, (index) {
            final url = 'https://picsum.photos/400/300?random=$index';
            return GestureDetector(
              onTap: () => _imageViewer.showImage(url, title: '图片 ${index + 1}'),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(url, fit: BoxFit.cover),
              ),
            );
          }),
        ),
      ],
    );
  }
}
