library;

import 'package:get/get.dart';

class PushNotificationService extends GetxService {
  static PushNotificationService get to => Get.find();
  
  final RxBool isInitialized = false.obs;
  final RxBool hasPermission = false.obs;
  final RxString token = ''.obs;
  final RxList<PushMessage> messages = <PushMessage>[].obs;
  
  void Function(PushMessage message)? onMessageReceived;
  void Function(PushMessage message)? onMessageOpened;
  void Function(String token)? onTokenRefresh;
  
  Future<void> init({
    String? appId,
    String? channel,
    bool debugMode = false,
  }) async {
    try {
      // 初始化推送服务
      isInitialized.value = true;
      
      // 获取权限
      await requestPermission();
      
      // 获取token
      _getToken();
      
      // 监听消息
      _setupListeners();
    } catch (e) {
      isInitialized.value = false;
    }
  }
  
  Future<bool> requestPermission() async {
    try {
      hasPermission.value = true;
      return true;
    } catch (e) {
      hasPermission.value = false;
      return false;
    }
  }
  
  Future<void> _getToken() async {
    // 获取推送token
    token.value = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
    onTokenRefresh?.call(token.value);
  }
  
  void _setupListeners() {
    // 监听消息接收
    // 监听消息点击
  }
  
  Future<void> sendLocalNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    final message = PushMessage(
      id: id.toString(),
      title: title,
      body: body,
      payload: payload,
      type: PushMessageType.local,
    );
    
    messages.insert(0, message);
    onMessageReceived?.call(message);
  }
  
  Future<void> cancelNotification(int id) async {
    // 取消指定通知
  }
  
  Future<void> cancelAllNotifications() async {
    // 取消所有通知
  }
  
  List<PushMessage> getUnreadMessages() {
    return messages.where((m) => !m.isRead).toList();
  }
  
  void markAsRead(String messageId) {
    final index = messages.indexWhere((m) => m.id == messageId);
    if (index != -1) {
      messages[index].isRead = true;
      messages.refresh();
    }
  }
  
  void markAllAsRead() {
    for (final message in messages) {
      message.isRead = true;
    }
    messages.refresh();
  }
  
  void clearMessages() {
    messages.clear();
  }
}

class PushMessage {
  final String id;
  final String title;
  final String body;
  final String? payload;
  final PushMessageType type;
  DateTime createdAt;
  bool isRead;
  
  PushMessage({
    required this.id,
    required this.title,
    required this.body,
    this.payload,
    this.type = PushMessageType.remote,
    DateTime? createdAt,
    this.isRead = false,
  }) : createdAt = createdAt ?? DateTime.now();
}

enum PushMessageType { remote, local }
