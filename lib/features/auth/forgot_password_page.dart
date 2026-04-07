library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final phoneController = TextEditingController();
  final codeController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  
  final RxBool isLoading = false.obs;
  final RxBool isPasswordVisible = false.obs;
  final RxInt countdown = 0.obs;
  
  @override
  void onClose() {
    phoneController.dispose();
    codeController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
  
  Future<void> sendCode() async {
    if (phoneController.text.isEmpty) {
      Get.snackbar('提示', '请输入手机号');
      return;
    }
    
    if (!GetUtils.isPhoneNumber(phoneController.text)) {
      Get.snackbar('提示', '请输入正确的手机号');
      return;
    }
    
    isLoading.value = true;
    
    try {
      await Future.delayed(const Duration(seconds: 1));
      
      Get.snackbar('成功', '验证码已发送');
      
      countdown.value = 60;
      _startCountdown();
    } catch (e) {
      Get.snackbar('错误', '验证码发送失败');
    } finally {
      isLoading.value = false;
    }
  }
  
  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (countdown.value > 0) {
        countdown.value--;
        _startCountdown();
      }
    });
  }
  
  Future<void> resetPassword() async {
    if (phoneController.text.isEmpty) {
      Get.snackbar('提示', '请输入手机号');
      return;
    }
    
    if (codeController.text.isEmpty) {
      Get.snackbar('提示', '请输入验证码');
      return;
    }
    
    if (newPasswordController.text.isEmpty) {
      Get.snackbar('提示', '请输入新密码');
      return;
    }
    
    if (newPasswordController.text.length < 6) {
      Get.snackbar('提示', '密码至少6位');
      return;
    }
    
    if (newPasswordController.text != confirmPasswordController.text) {
      Get.snackbar('提示', '两次密码不一致');
      return;
    }
    
    isLoading.value = true;
    
    try {
      await Future.delayed(const Duration(seconds: 2));
      
      Get.snackbar('成功', '密码重置成功，请重新登录');
      Get.back();
    } catch (e) {
      Get.snackbar('错误', '重置失败，请稍后重试');
    } finally {
      isLoading.value = false;
    }
  }
}

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotPasswordController());
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('忘记密码'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              '重置密码',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '请输入您的手机号，我们将发送验证码',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 40),
            _buildPhoneInput(controller),
            const SizedBox(height: 16),
            _buildCodeInput(controller),
            const SizedBox(height: 16),
            _buildPasswordInput(controller),
            const SizedBox(height: 16),
            _buildConfirmPasswordInput(controller),
            const SizedBox(height: 32),
            _buildSubmitButton(controller),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPhoneInput(ForgotPasswordController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller.phoneController,
        keyboardType: TextInputType.phone,
        decoration: const InputDecoration(
          hintText: '请输入手机号',
          hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
          prefixIcon: Icon(Icons.phone, color: Color(0xFF9CA3AF)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
  
  Widget _buildCodeInput(ForgotPasswordController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller.codeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: '请输入验证码',
                hintStyle: TextStyle(color: Color(0xFF9CA3AF)),
                prefixIcon: Icon(Icons.verified_user, color: Color(0xFF9CA3AF)),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
            ),
          ),
          Obx(() => TextButton(
            onPressed: controller.countdown.value > 0 ? null : controller.sendCode,
            child: Text(
              controller.countdown.value > 0
                  ? '${controller.countdown.value}s'
                  : '获取验证码',
              style: TextStyle(
                color: controller.countdown.value > 0
                    ? const Color(0xFF9CA3AF)
                    : const Color(0xFF6366F1),
              ),
            ),
          )),
        ],
      ),
    );
  }
  
  Widget _buildPasswordInput(ForgotPasswordController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Obx(() => TextField(
        controller: controller.newPasswordController,
        obscureText: !controller.isPasswordVisible.value,
        decoration: InputDecoration(
          hintText: '请输入新密码',
          hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
          prefixIcon: const Icon(Icons.lock, color: Color(0xFF9CA3AF)),
          suffixIcon: IconButton(
            icon: Icon(
              controller.isPasswordVisible.value
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: const Color(0xFF9CA3AF),
            ),
            onPressed: () {
              controller.isPasswordVisible.value = !controller.isPasswordVisible.value;
            },
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      )),
    );
  }
  
  Widget _buildConfirmPasswordInput(ForgotPasswordController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Obx(() => TextField(
        controller: controller.confirmPasswordController,
        obscureText: !controller.isPasswordVisible.value,
        decoration: InputDecoration(
          hintText: '请确认新密码',
          hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
          prefixIcon: const Icon(Icons.lock, color: Color(0xFF9CA3AF)),
          suffixIcon: IconButton(
            icon: Icon(
              controller.isPasswordVisible.value
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: const Color(0xFF9CA3AF),
            ),
            onPressed: () {
              controller.isPasswordVisible.value = !controller.isPasswordVisible.value;
            },
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      )),
    );
  }
  
  Widget _buildSubmitButton(ForgotPasswordController controller) {
    return Obx(() => SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: controller.isLoading.value ? null : controller.resetPassword,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6366F1),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: controller.isLoading.value
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                '重置密码',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    ));
  }
}
