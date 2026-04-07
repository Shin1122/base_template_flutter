# Flutter 扩展模块使用指南

## 项目结构

```
lib/
├── core/                          # 核心模块
│   ├── constants/
│   │   ├── env_config.dart        # 环境配置
│   │   └── extensions_config.dart # 扩展模块开关
│   ├── services/
│   │   ├── base_service.dart      # 服务基类
│   │   └── extension_loader.dart  # 扩展加载器
│   └── utils/
│       ├── debug_utils.dart       # 调试工具
│       └── env_utils.dart         # 环境工具
│
├── extensions/                    # 扩展模块
│   ├── business_components/       # 通用业务组件
│   ├── device_hardware/           # 设备与硬件交互
│   ├── commercial/                # 运营与商业化
│   ├── developer_tools/           # 开发工具
│   └── multimedia/                # 多媒体
│
└── features/                      # 业务功能
    └── demo/                      # 演示页面
```

## 快速开始

### 1. 环境配置

在 `core/constants/env_config.dart` 中配置环境：

```dart
// 切换环境
const String env = String.fromEnvironment('ENV', defaultValue: 'dev');

// 运行命令
flutter run --dart-define=ENV=prod
```

### 2. 扩展模块开关

在 `core/constants/extensions_config.dart` 中控制模块启用：

```dart
static const bool enableBiometrics = true;  // 启用生物识别
static const bool enableQrScanner = true;    // 启用扫码
static const bool enableAds = false;         // 禁用广告
```

## 模块使用示例

### 通用业务组件

#### 1. 文件上传队列

```dart
// 获取服务实例
final uploadService = Get.put(UploadQueueService());

// 添加上传任务
uploadService.addTask(UploadTask(
  id: 'task_1',
  file: File('/path/to/file.jpg'),
  url: 'https://api.example.com/upload',
  onProgress: (progress) => print('进度: $progress'),
  onSuccess: (url) => print('上传成功: $url'),
  onError: (error) => print('上传失败: $error'),
));

// 批量上传
uploadService.addTasks([task1, task2, task3]);

// 取消任务
uploadService.cancelTask('task_1');
```

#### 2. 地区选择器

```dart
// 获取服务实例
final regionPicker = RegionPickerService();

// 获取所有省份
final provinces = regionPicker.provinces;

// 获取城市
final cities = regionPicker.getCity('440000', '440300');

// 获取区县
final districts = regionPicker.getDistrict('440000', '440300', '440305');
```

#### 3. 动态表单生成器

```dart
// JSON配置
final formConfig = {
  "title": "用户反馈",
  "fields": [
    {
      "key": "name",
      "label": "姓名",
      "type": "text",
      "required": true,
    },
    {
      "key": "phone",
      "label": "手机号",
      "type": "phone",
      "required": true,
    },
    {
      "key": "feedback",
      "label": "反馈内容",
      "type": "textarea",
      "maxLength": 500,
    },
  ],
};

// 解析配置
final config = DynamicFormService().parseConfig(formConfig);

// 验证表单
final errors = DynamicFormService().validateForm(config, values);
```

#### 4. 刷新加载列表

```dart
// 创建控制器
final controller = RefreshListController<User>(
  fetchData: (page, pageSize) async {
    final response = await api.getUsers(page: page, pageSize: pageSize);
    return response.data;
  },
);

// 在页面中使用
RefreshListWidget<User>(
  controller: controller,
  itemBuilder: (context, user, index) {
    return ListTile(title: Text(user.name));
  },
);
```

### 设备与硬件交互

#### 1. 生物识别认证

```dart
// 获取服务实例
final biometricsService = Get.put(BiometricsAuthService());

// 检查是否可用
if (await biometricsService.isAvailable) {
  // 进行认证
  final authenticated = await biometricsService.authenticate(
    localizedReason: '请使用指纹或面容ID登录',
  );
  
  if (authenticated) {
    // 认证成功
  }
}
```

#### 2. 扫码模块

```dart
// 扫描二维码
final result = await QrScannerService.scanQrCode(
  title: '扫描二维码',
  showTorchButton: true,
  showCameraSwitch: true,
);

if (result != null) {
  print('扫描结果: $result');
}
```

#### 3. 媒体选择器

```dart
// 获取服务实例
final mediaPicker = Get.put(MediaPickerService());

// 选择图片
final image = await mediaPicker.pickImage(
  source: MediaSource.gallery,
  imageQuality: 80,
);

// 选择并裁剪图片
final croppedImage = await mediaPicker.pickAndCropImage(
  source: MediaSource.camera,
  cropStyle: ImageCropStyle.circle,  // 圆形裁剪
);

// 选择多张图片
final images = await mediaPicker.pickMultiImages();

// 显示选择对话框
await mediaPicker.showImageSourceDialog(
  onImagePicked: (file) {
    print('选择的图片: ${file.path}');
  },
  enableCrop: true,
);
```

#### 4. 蓝牙组件

```dart
// 获取服务实例
final bluetoothService = Get.put(BluetoothService());

// 检查是否可用
if (bluetoothService.isAvailable.value) {
  // 开始扫描
  await bluetoothService.startScan();
  
  // 监听发现的设备
  ever(bluetoothService.discoveredDevices, (devices) {
    print('发现设备: ${devices.length}');
  });
  
  // 连接设备
  final device = devices.first.device;
  await bluetoothService.connect(device);
  
  // 读写特征值
  final services = await bluetoothService.discoverServices(device);
  // ...
}
```

### 运营与商业化

#### 1. 埋点统计

```dart
// 获取服务实例
final analytics = Get.put(AnalyticsService());

// 添加统计提供商
await analytics.addProvider(UmengAnalyticsProvider());
await analytics.addProvider(FirebaseAnalyticsProvider());

// 追踪事件
await analytics.trackEvent('button_click', properties: {
  'button_name': 'submit',
  'page': 'home',
});

// 追踪页面浏览
await analytics.trackPageView('home_page');

// 设置用户信息
await analytics.setUserId('user_123');
await analytics.setUserProperty('vip', true);
```

#### 2. 应用更新

```dart
// 获取服务实例
final updateService = Get.put(AppUpdateService());

// 检查更新
final versionInfo = await updateService.checkUpdate();

if (versionInfo != null && versionInfo.needUpdate) {
  // 显示更新对话框
  await updateService.showUpdateDialog(versionInfo);
  
  // 或直接跳转应用商店
  await updateService.openAppStore();
}
```

#### 3. 广告位

```dart
// 获取服务实例
final adsService = Get.put(AdsService());

// 注册广告提供商
await adsService.registerProvider(AdType.banner, PangleAdProvider());
await adsService.registerProvider(AdType.rewarded, GDTAdProvider());

// 显示Banner广告
Widget bannerAd = adsService.getBannerAd('banner_ad_id');

// 显示激励视频广告
final rewarded = await adsService.showRewardedAd('rewarded_ad_id');
if (rewarded) {
  // 发放奖励
}
```

### 开发工具

#### 1. 调试面板

```dart
// 显示调试面板
DebugPanelService.show();

// 记录日志
DebugPanelService.log('这是一条调试日志');

// 或使用调试工具
DebugUtils.log('TAG', '这是一条日志');
DebugUtils.logNetwork('GET', 'https://api.example.com');
```

#### 2. 环境工具

```dart
// 获取当前环境
print(EnvUtils.currentEnvName);

// 获取API地址
print(EnvUtils.fullApiUrl);

// 判断是否显示调试信息
if (EnvUtils.shouldShowDebugInfo) {
  // 显示调试UI
}
```

### 多媒体

#### 1. 视频播放器

```dart
// 获取服务实例
final videoService = Get.put(VideoPlayerService());

// 初始化播放器
final controller = await videoService.initializePlayer(
  'https://example.com/video.mp4',
  autoPlay: true,
);

// 在页面中使用
if (controller != null) {
  return VideoPlayerWidget(controller: controller);
}

// 控制播放
videoService.play('video_key');
videoService.pause('video_key');
videoService.seekTo('video_key', Duration(seconds: 30));
```

#### 2. 音频播放器

```dart
// 获取服务实例
final audioService = Get.put(AudioPlayerService());

// 设置音频源
await audioService.setUrl('https://example.com/audio.mp3');

// 播放控制
await audioService.play();
await audioService.pause();
await audioService.seek(Duration(seconds: 30));

// 设置音量和速度
await audioService.setVolume(0.8);
await audioService.setSpeed(1.5);

// 在页面中使用
AudioPlayerWidget(service: audioService);
```

#### 3. 图片浏览器

```dart
// 获取服务实例
final imageViewer = Get.put(ImageViewerService());

// 查看单张图片
await imageViewer.showImage(
  'https://example.com/image.jpg',
  heroTag: 'image_hero',
  title: '图片预览',
);

// 查看多张图片
await imageViewer.showImages(
  [
    'https://example.com/image1.jpg',
    'https://example.com/image2.jpg',
    'https://example.com/image3.jpg',
  ],
  initialIndex: 0,
);
```

## Demo页面

项目包含一个Demo汇总页面，可以从首页快速跳转查看所有组件演示。

在首页点击"组件演示"按钮即可查看。

## 注意事项

1. **权限配置**：部分功能需要在原生平台配置权限
   - 生物识别：iOS需要在Info.plist配置NSFaceIDUsageDescription
   - 相机/相册：需要配置相机和相册权限
   - 蓝牙：需要配置蓝牙权限

2. **平台差异**：某些功能在不同平台可能有差异
   - 生物识别：iOS支持FaceID/TouchID，Android支持指纹
   - 应用更新：iOS只能跳转App Store，Android可下载APK

3. **性能优化**：
   - 使用Get.lazyPut延迟加载服务
   - 及时释放不需要的资源
   - 大文件上传使用队列管理

4. **错误处理**：
   - 所有服务都包含错误处理
   - 建议在使用时添加try-catch
   - 使用DebugPanel查看日志

## 扩展新模块

要添加新的扩展模块：

1. 在 `extensions/` 目录下创建模块文件夹
2. 在 `extensions_config.dart` 中添加开关配置
3. 在 `extension_loader.dart` 中注册加载逻辑
4. 在Demo页面添加演示入口

## 依赖包

项目使用的主要依赖包：

- **状态管理**: get
- **网络请求**: dio
- **本地存储**: get_storage, isar
- **UI组件**: flutter_screenutil, easy_refresh
- **硬件交互**: local_auth, mobile_scanner, image_picker, flutter_blue_plus
- **多媒体**: video_player, chewie, just_audio, photo_view
- **工具类**: flutter_dotenv, package_info_plus, connectivity_plus

完整依赖列表请查看 `pubspec.yaml`
