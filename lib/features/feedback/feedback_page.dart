library;

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/feedback_model.dart';
import '../../extensions/device_hardware/media_picker/media_picker_service.dart';

class FeedbackController extends GetxController {
  final RxString selectedType = 'suggestion'.obs;
  final RxString title = ''.obs;
  final RxString content = ''.obs;
  final RxList<String> images = <String>[].obs;
  final RxString contact = ''.obs;
  final RxBool isSubmitting = false.obs;
  
  final List<Map<String, dynamic>> feedbackTypes = [
    {'value': 'suggestion', 'label': '功能建议', 'icon': Icons.lightbulb_outline},
    {'value': 'bug', 'label': '问题上报', 'icon': Icons.bug_report},
    {'value': 'feature', 'label': '新功能请求', 'icon': Icons.add_circle_outline},
    {'value': 'other', 'label': '其他', 'icon': Icons.more_horiz},
  ];
  
  void selectType(String type) {
    selectedType.value = type;
  }
  
  Future<void> pickImages() async {
    final mediaPicker = Get.find<MediaPickerService>();
    
    final image = await mediaPicker.pickImage(
      source: MediaSource.gallery,
      imageQuality: 80,
      maxWidth: 1920,
    );
    
    if (image != null && images.length < 4) {
      images.add(image.path);
    }
  }
  
  void removeImage(int index) {
    if (index >= 0 && index < images.length) {
      images.removeAt(index);
    }
  }
  
  Future<void> submit() async {
    if (title.value.isEmpty) {
      Get.snackbar('提示', '请输入标题');
      return;
    }
    
    if (content.value.isEmpty) {
      Get.snackbar('提示', '请输入反馈内容');
      return;
    }
    
    isSubmitting.value = true;
    
    try {
      await Future.delayed(const Duration(seconds: 2));
      
      final feedback = FeedbackModel()
        ..title = title.value
        ..content = content.value
        ..type = selectedType.value
        ..images = images.toList()
        ..contact = contact.value.isEmpty ? null : contact.value;
      
      print('提交反馈: ${feedback.toMap()}');
      
      Get.snackbar('成功', '感谢您的反馈，我们会尽快处理');
      Get.back();
    } catch (e) {
      Get.snackbar('错误', '提交失败，请稍后重试');
    } finally {
      isSubmitting.value = false;
    }
  }
}

class FeedbackPage extends StatelessWidget {
  const FeedbackPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FeedbackController());
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('意见反馈'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTypeSelector(controller),
            const SizedBox(height: 24),
            _buildTitleInput(controller),
            const SizedBox(height: 16),
            _buildContentInput(controller),
            const SizedBox(height: 16),
            _buildImagePicker(controller),
            const SizedBox(height: 16),
            _buildContactInput(controller),
            const SizedBox(height: 32),
            _buildSubmitButton(controller),
          ],
        ),
      ),
    );
  }
  
  Widget _buildTypeSelector(FeedbackController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '反馈类型',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 12),
        Obx(() => Wrap(
          spacing: 12,
          runSpacing: 12,
          children: controller.feedbackTypes.map((type) {
            final isSelected = controller.selectedType.value == type['value'];
            return GestureDetector(
              onTap: () => controller.selectType(type['value']),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF6366F1) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? const Color(0xFF6366F1) : const Color(0xFFE5E7EB),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      type['icon'],
                      size: 20,
                      color: isSelected ? Colors.white : const Color(0xFF6B7280),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      type['label'],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.white : const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        )),
      ],
    );
  }
  
  Widget _buildTitleInput(FeedbackController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        onChanged: (value) => controller.title.value = value,
        decoration: const InputDecoration(
          hintText: '请输入标题',
          hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(16),
        ),
      ),
    );
  }
  
  Widget _buildContentInput(FeedbackController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        onChanged: (value) => controller.content.value = value,
        maxLines: 6,
        decoration: const InputDecoration(
          hintText: '请详细描述您的问题或建议...',
          hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(16),
        ),
      ),
    );
  }
  
  Widget _buildImagePicker(FeedbackController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              '上传截图',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '（最多4张）',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Obx(() => Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ...controller.images.asMap().entries.map((entry) {
              return Stack(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: FileImage(File(entry.value)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: -4,
                    right: -4,
                    child: GestureDetector(
                      onTap: () => controller.removeImage(entry.key),
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
            if (controller.images.length < 4)
              GestureDetector(
                onTap: controller.pickImages,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate,
                        size: 32,
                        color: Color(0xFF9CA3AF),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '添加图片',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        )),
      ],
    );
  }
  
  Widget _buildContactInput(FeedbackController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        onChanged: (value) => controller.contact.value = value,
        decoration: const InputDecoration(
          hintText: '联系方式（选填）',
          hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(16),
        ),
      ),
    );
  }
  
  Widget _buildSubmitButton(FeedbackController controller) {
    return Obx(() => SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: controller.isSubmitting.value ? null : controller.submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6366F1),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: controller.isSubmitting.value
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                '提交反馈',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    ));
  }
}
