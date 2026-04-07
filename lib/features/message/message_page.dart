library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/message_model.dart';

class MessageController extends GetxController {
  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final RxString selectedType = 'all'.obs;
  final RxBool isLoading = false.obs;
  
  final List<Map<String, dynamic>> messageTypes = [
    {'value': 'all', 'label': '全部'},
    {'value': 'system', 'label': '系统消息'},
    {'value': 'notification', 'label': '通知消息'},
    {'value': 'promotion', 'label': '活动推广'},
  ];
  
  @override
  void onInit() {
    super.onInit();
    loadMessages();
  }
  
  Future<void> loadMessages() async {
    isLoading.value = true;
    
    await Future.delayed(const Duration(seconds: 1));
    
    messages.value = [
      (MessageModel()
        ..id = 1
        ..title = '系统维护通知'
        ..content = '系统将于今晚22:00-24:00进行维护升级，届时部分功能可能无法正常使用，请您提前做好准备。'
        ..type = 'system'
        ..status = 'unread'
        ..createdAt = DateTime.now().subtract(const Duration(hours: 2))),
      (MessageModel()
        ..id = 2
        ..title = '新版本发布'
        ..content = '新版本V2.0.0已发布，新增多项功能优化，快来体验吧！'
        ..type = 'notification'
        ..status = 'read'
        ..imageUrl = 'https://example.com/version.jpg'
        ..actionText = '立即更新'
        ..actionUrl = 'https://example.com/update'
        ..createdAt = DateTime.now().subtract(const Duration(days: 1))
        ..readAt = DateTime.now().subtract(const Duration(hours: 20))),
      (MessageModel()
        ..id = 3
        ..title = '限时优惠活动'
        ..content = 'VIP会员限时5折优惠，活动时间：2024.01.01-2024.01.07，错过再等一年！'
        ..type = 'promotion'
        ..status = 'unread'
        ..imageUrl = 'https://example.com/promotion.jpg'
        ..actionText = '立即参与'
        ..actionUrl = 'https://example.com/promotion'
        ..createdAt = DateTime.now().subtract(const Duration(days: 2))),
      (MessageModel()
        ..id = 4
        ..title = '账户安全提醒'
        ..content = '检测到您的账户在新设备登录，如非本人操作，请立即修改密码。'
        ..type = 'system'
        ..status = 'read'
        ..createdAt = DateTime.now().subtract(const Duration(days: 3))
        ..readAt = DateTime.now().subtract(const Duration(days: 2))),
      (MessageModel()
        ..id = 5
        ..title = '功能更新通知'
        ..content = '新增夜间模式、离线下载等功能，提升您的使用体验。'
        ..type = 'notification'
        ..status = 'read'
        ..createdAt = DateTime.now().subtract(const Duration(days: 5))
        ..readAt = DateTime.now().subtract(const Duration(days: 4))),
    ];
    
    isLoading.value = false;
  }
  
  void selectType(String type) {
    selectedType.value = type;
  }
  
  List<MessageModel> get filteredMessages {
    if (selectedType.value == 'all') {
      return messages;
    }
    return messages.where((m) => m.type == selectedType.value).toList();
  }
  
  Future<void> markAsRead(MessageModel message) async {
    final index = messages.indexWhere((m) => m.id == message.id);
    if (index >= 0) {
      messages[index] = message.copyWith(
        status: 'read',
        readAt: DateTime.now(),
      );
    }
  }
  
  Future<void> deleteMessage(MessageModel message) async {
    messages.removeWhere((m) => m.id == message.id);
    Get.snackbar('成功', '消息已删除');
  }
  
  Future<void> markAllAsRead() async {
    for (var i = 0; i < messages.length; i++) {
      if (messages[i].status == 'unread') {
        messages[i] = messages[i].copyWith(
          status: 'read',
          readAt: DateTime.now(),
        );
      }
    }
    Get.snackbar('成功', '全部标记为已读');
  }
  
  int get unreadCount {
    return messages.where((m) => m.status == 'unread').length;
  }
}

class MessagePage extends StatelessWidget {
  const MessagePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MessageController());
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('消息中心'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
        actions: [
          TextButton(
            onPressed: controller.markAllAsRead,
            child: const Text('全部已读'),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildTypeTabs(controller),
          Expanded(
            child: _buildMessageList(controller),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTypeTabs(MessageController controller) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Obx(() => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: controller.messageTypes.map((type) {
            final isSelected = controller.selectedType.value == type['value'];
            return GestureDetector(
              onTap: () => controller.selectType(type['value']),
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF6366F1) : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  type['label'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : const Color(0xFF6B7280),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      )),
    );
  }
  
  Widget _buildMessageList(MessageController controller) {
    return Obx(() {
      final messages = controller.filteredMessages;
      
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      
      if (messages.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.inbox_outlined,
                size: 64,
                color: Color(0xFF9CA3AF),
              ),
              SizedBox(height: 16),
              Text(
                '暂无消息',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        );
      }
      
      return RefreshIndicator(
        onRefresh: controller.loadMessages,
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            return _buildMessageItem(controller, messages[index]);
          },
        ),
      );
    });
  }
  
  Widget _buildMessageItem(MessageController controller, MessageModel message) {
    return GestureDetector(
      onTap: () => _showMessageDetail(controller, message),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: message.status == 'unread'
                        ? const Color(0xFFEF4444)
                        : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    message.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: message.status == 'unread'
                          ? FontWeight.w600
                          : FontWeight.normal,
                      color: const Color(0xFF1F2937),
                    ),
                  ),
                ),
                Text(
                  _formatTime(message.createdAt),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              message.content,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
                height: 1.5,
              ),
            ),
            if (message.actionText != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  const Spacer(),
                  TextButton(
                    onPressed: () {
                      print('跳转: ${message.actionUrl}');
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF6366F1),
                    ),
                    child: Text(message.actionText!),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
  
  void _showMessageDetail(MessageController controller, MessageModel message) {
    controller.markAsRead(message);
    
    Get.dialog(
      Dialog(
        child: Container(
          constraints: const BoxConstraints(maxHeight: 500),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        message.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Get.back(),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message.content,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.6,
                          color: Color(0xFF374151),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '时间: ${message.createdAt.toString()}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (message.actionText != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            print('跳转: ${message.actionUrl}');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6366F1),
                            foregroundColor: Colors.white,
                          ),
                          child: Text(message.actionText!),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  
  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}分钟前';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}小时前';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}天前';
    } else {
      return '${time.month}月${time.day}日';
    }
  }
}
