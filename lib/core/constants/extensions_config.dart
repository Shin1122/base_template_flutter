library;

class ExtensionsConfig {
  // 业务组件
  static bool enableFileUpload = true;
  static bool enableRegionPicker = true;
  static bool enableDynamicForm = true;
  static bool enableRefreshList = true;
  
  // 设备硬件
  static bool enableBiometrics = true;
  static bool enableQrScanner = true;
  static bool enableMediaPicker = true;
  static bool enableBluetooth = true;
  
  // 商业模块
  static bool enableAnalytics = true;
  static bool enableAppUpdate = true;
  static bool enableAds = false;
  
  // 开发者工具
  static bool enableDebugPanel = true;
  static bool enableNetworkSimulator = true;
  
  // 多媒体
  static bool enableVideoPlayer = true;
  static bool enableAudioPlayer = true;
  static bool enableImageViewer = true;
  
  // 新增核心功能
  static bool enablePushNotification = false;
  static bool enableShare = false;
  static bool enablePayment = false;
  static bool enableLocation = false;
  static bool enableI18n = false;
  static bool enableImageCompressor = true;
  static bool enableFileDownloader = true;
  static bool enablePdfViewer = false;
  static bool enableQrcodeGenerator = true;
  static bool enableLottieAnimation = false;
  static bool enableLogReporter = false;
  static bool enableCamera = true;
  static bool enableAudioRecorder = true;
  
  static void configure({
    // 业务组件
    bool? enableFileUpload,
    bool? enableRegionPicker,
    bool? enableDynamicForm,
    bool? enableRefreshList,
    
    // 设备硬件
    bool? enableBiometrics,
    bool? enableQrScanner,
    bool? enableMediaPicker,
    bool? enableBluetooth,
    
    // 商业模块
    bool? enableAnalytics,
    bool? enableAppUpdate,
    bool? enableAds,
    
    // 开发者工具
    bool? enableDebugPanel,
    bool? enableNetworkSimulator,
    
    // 多媒体
    bool? enableVideoPlayer,
    bool? enableAudioPlayer,
    bool? enableImageViewer,
    
    // 新增核心功能
    bool? enablePushNotification,
    bool? enableShare,
    bool? enablePayment,
    bool? enableLocation,
    bool? enableI18n,
    bool? enableImageCompressor,
    bool? enableFileDownloader,
    bool? enablePdfViewer,
    bool? enableQrcodeGenerator,
    bool? enableLottieAnimation,
    bool? enableLogReporter,
    bool? enableCamera,
    bool? enableAudioRecorder,
  }) {
    ExtensionsConfig.enableFileUpload = enableFileUpload ?? ExtensionsConfig.enableFileUpload;
    ExtensionsConfig.enableRegionPicker = enableRegionPicker ?? ExtensionsConfig.enableRegionPicker;
    ExtensionsConfig.enableDynamicForm = enableDynamicForm ?? ExtensionsConfig.enableDynamicForm;
    ExtensionsConfig.enableRefreshList = enableRefreshList ?? ExtensionsConfig.enableRefreshList;
    
    ExtensionsConfig.enableBiometrics = enableBiometrics ?? ExtensionsConfig.enableBiometrics;
    ExtensionsConfig.enableQrScanner = enableQrScanner ?? ExtensionsConfig.enableQrScanner;
    ExtensionsConfig.enableMediaPicker = enableMediaPicker ?? ExtensionsConfig.enableMediaPicker;
    ExtensionsConfig.enableBluetooth = enableBluetooth ?? ExtensionsConfig.enableBluetooth;
    
    ExtensionsConfig.enableAnalytics = enableAnalytics ?? ExtensionsConfig.enableAnalytics;
    ExtensionsConfig.enableAppUpdate = enableAppUpdate ?? ExtensionsConfig.enableAppUpdate;
    ExtensionsConfig.enableAds = enableAds ?? ExtensionsConfig.enableAds;
    
    ExtensionsConfig.enableDebugPanel = enableDebugPanel ?? ExtensionsConfig.enableDebugPanel;
    ExtensionsConfig.enableNetworkSimulator = enableNetworkSimulator ?? ExtensionsConfig.enableNetworkSimulator;
    
    ExtensionsConfig.enableVideoPlayer = enableVideoPlayer ?? ExtensionsConfig.enableVideoPlayer;
    ExtensionsConfig.enableAudioPlayer = enableAudioPlayer ?? ExtensionsConfig.enableAudioPlayer;
    ExtensionsConfig.enableImageViewer = enableImageViewer ?? ExtensionsConfig.enableImageViewer;
    
    ExtensionsConfig.enablePushNotification = enablePushNotification ?? ExtensionsConfig.enablePushNotification;
    ExtensionsConfig.enableShare = enableShare ?? ExtensionsConfig.enableShare;
    ExtensionsConfig.enablePayment = enablePayment ?? ExtensionsConfig.enablePayment;
    ExtensionsConfig.enableLocation = enableLocation ?? ExtensionsConfig.enableLocation;
    ExtensionsConfig.enableI18n = enableI18n ?? ExtensionsConfig.enableI18n;
    ExtensionsConfig.enableImageCompressor = enableImageCompressor ?? ExtensionsConfig.enableImageCompressor;
    ExtensionsConfig.enableFileDownloader = enableFileDownloader ?? ExtensionsConfig.enableFileDownloader;
    ExtensionsConfig.enablePdfViewer = enablePdfViewer ?? ExtensionsConfig.enablePdfViewer;
    ExtensionsConfig.enableQrcodeGenerator = enableQrcodeGenerator ?? ExtensionsConfig.enableQrcodeGenerator;
    ExtensionsConfig.enableLottieAnimation = enableLottieAnimation ?? ExtensionsConfig.enableLottieAnimation;
    ExtensionsConfig.enableLogReporter = enableLogReporter ?? ExtensionsConfig.enableLogReporter;
    ExtensionsConfig.enableCamera = enableCamera ?? ExtensionsConfig.enableCamera;
    ExtensionsConfig.enableAudioRecorder = enableAudioRecorder ?? ExtensionsConfig.enableAudioRecorder;
  }
  
  static List<String> get enabledExtensions {
    final extensions = <String>[];
    
    if (enableFileUpload) extensions.add('file_upload');
    if (enableRegionPicker) extensions.add('region_picker');
    if (enableDynamicForm) extensions.add('dynamic_form');
    if (enableRefreshList) extensions.add('refresh_list');
    
    if (enableBiometrics) extensions.add('biometrics');
    if (enableQrScanner) extensions.add('qr_scanner');
    if (enableMediaPicker) extensions.add('media_picker');
    if (enableBluetooth) extensions.add('bluetooth');
    
    if (enableAnalytics) extensions.add('analytics');
    if (enableAppUpdate) extensions.add('app_update');
    if (enableAds) extensions.add('ads');
    
    if (enableDebugPanel) extensions.add('debug_panel');
    if (enableNetworkSimulator) extensions.add('network_simulator');
    
    if (enableVideoPlayer) extensions.add('video_player');
    if (enableAudioPlayer) extensions.add('audio_player');
    if (enableImageViewer) extensions.add('image_viewer');
    
    if (enablePushNotification) extensions.add('push_notification');
    if (enableShare) extensions.add('share');
    if (enablePayment) extensions.add('payment');
    if (enableLocation) extensions.add('location');
    if (enableI18n) extensions.add('i18n');
    if (enableImageCompressor) extensions.add('image_compressor');
    if (enableFileDownloader) extensions.add('file_downloader');
    if (enablePdfViewer) extensions.add('pdf_viewer');
    if (enableQrcodeGenerator) extensions.add('qrcode_generator');
    if (enableLottieAnimation) extensions.add('lottie_animation');
    if (enableLogReporter) extensions.add('log_reporter');
    if (enableCamera) extensions.add('camera');
    if (enableAudioRecorder) extensions.add('audio_recorder');
    
    return extensions;
  }
  
  static bool isExtensionEnabled(String extensionName) {
    return enabledExtensions.contains(extensionName);
  }
}
