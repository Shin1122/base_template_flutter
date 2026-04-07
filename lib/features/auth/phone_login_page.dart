library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/routes.dart';

class PhoneLoginController extends GetxController {
  final phoneController = TextEditingController();
  final codeController = TextEditingController();
  
  final RxBool isLoading = false.obs;
  final RxInt countdown = 0.obs;
  final RxBool agreedToTerms = false.obs;
  
  @override
  void onClose() {
    phoneController.dispose();
    codeController.dispose();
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
  
  Future<void> login() async {
    if (phoneController.text.isEmpty) {
      Get.snackbar('提示', '请输入手机号');
      return;
    }
    
    if (codeController.text.isEmpty) {
      Get.snackbar('提示', '请输入验证码');
      return;
    }
    
    if (!agreedToTerms.value) {
      Get.snackbar('提示', '请同意用户协议和隐私政策');
      return;
    }
    
    isLoading.value = true;
    
    try {
      await Future.delayed(const Duration(seconds: 2));
      
      Get.snackbar('成功', '登录成功');
      Get.offAllNamed(Routes.home);
    } catch (e) {
      Get.snackbar('错误', '登录失败');
    } finally {
      isLoading.value = false;
    }
  }
  
  void toggleAgreement() {
    agreedToTerms.value = !agreedToTerms.value;
  }
}

class PhoneLoginPage extends StatelessWidget {
  const PhoneLoginPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PhoneLoginController());
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('验证码登录'),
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
              '手机号登录',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '未注册的手机号将自动创建账号',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 40),
            _buildPhoneInput(controller),
            const SizedBox(height: 16),
            _buildCodeInput(controller),
            const SizedBox(height: 24),
            _buildAgreementCheckbox(controller),
            const SizedBox(height: 32),
            _buildLoginButton(controller),
            const SizedBox(height: 24),
            _buildDivider(),
            const SizedBox(height: 24),
            _buildOtherLoginMethods(),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPhoneInput(PhoneLoginController controller) {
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
  
  Widget _buildCodeInput(PhoneLoginController controller) {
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
  
  Widget _buildAgreementCheckbox(PhoneLoginController controller) {
    return Obx(() => Row(
      children: [
        Checkbox(
          value: controller.agreedToTerms.value,
          onChanged: (_) => controller.toggleAgreement(),
          activeColor: const Color(0xFF6366F1),
        ),
        Expanded(
          child: Wrap(
            children: [
              const Text(
                '我已阅读并同意',
                style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
              ),
              GestureDetector(
                onTap: () => print('用户协议'),
                child: const Text(
                  '《用户协议》',
                  style: TextStyle(fontSize: 12, color: Color(0xFF6366F1)),
                ),
              ),
              const Text(
                '和',
                style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
              ),
              GestureDetector(
                onTap: () => print('隐私政策'),
                child: const Text(
                  '《隐私政策》',
                  style: TextStyle(fontSize: 12, color: Color(0xFF6366F1)),
                ),
              ),
            ],
          ),
        ),
      ],
    ));
  }
  
  Widget _buildLoginButton(PhoneLoginController controller) {
    return Obx(() => SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: controller.isLoading.value ? null : controller.login,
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
                '登录',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    ));
  }
  
  Widget _buildDivider() {
    return const Row(
      children: [
        Expanded(child: Divider(color: Color(0xFFE5E7EB))),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            '其他登录方式',
            style: TextStyle(fontSize: 12, color: Color(0xFF9CA3AF)),
          ),
        ),
        Expanded(child: Divider(color: Color(0xFFE5E7EB))),
      ],
    );
  }
  
  Widget _buildOtherLoginMethods() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialButton(
          icon: Icons.account_circle,
          label: '账号登录',
          onTap: () => Get.back(),
        ),
        const SizedBox(width: 32),
        _buildSocialButton(
          icon: Icons.fingerprint,
          label: '生物识别',
          onTap: () => print('生物识别登录'),
        ),
      ],
    );
  }
  
  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, size: 28, color: const Color(0xFF6B7280)),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),
        ],
      ),
    );
  }
}
