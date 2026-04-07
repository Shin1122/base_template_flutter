// 登录/注册页面
// 
// 【文件作用】
// 提供用户登录和注册功能的统一入口页面
// 支持表单验证、密码可见性切换、登录/注册模式切换
// 
// 【使用场景】
// - 用户首次使用应用时进行注册
// - 已注册用户登录应用
// - 作为应用的主要认证入口
// 
// 【设计理念】
// - 使用单一页面处理登录和注册两种场景
// - 通过状态切换动态显示不同的表单字段
// - 采用响应式UI，实时反馈用户操作
// - 表单验证提供即时反馈，提升用户体验
// 
// 【架构说明】
// 采用GetView模式，分离控制器和视图
// - AuthController: 处理业务逻辑和状态管理
// - LoginPage: 负责UI渲染和用户交互
// 
// 【使用示例】
// ```dart
// // 路由跳转到登录页
// Get.toNamed(Routes.login);
// 
// // 替换当前页面为登录页
// Get.offAllNamed(Routes.login);
// ```
// 
// 【注意事项】
// - 登录成功后会清空导航栈并跳转到主页
// - 注册时会检查邮箱是否已被使用
// - 密码最少6位字符
// - 需要配合UserRepository使用
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/routes.dart';
import '../../core/utils/extensions.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';
import 'forgot_password_page.dart';
import 'phone_login_page.dart';

/// 认证控制器
/// 
/// 【作用】
/// 管理登录/注册页面的业务逻辑和状态
/// 
/// 【职责】
/// - 管理表单输入控制器
/// - 处理登录/注册逻辑
/// - 控制密码可见性
/// - 管理加载状态
/// 
/// 【状态管理】
/// 使用GetX的响应式状态管理（.obs）
/// - isLogin: 控制登录/注册模式切换
/// - isLoading: 控制加载状态显示
/// - isPasswordVisible: 控制密码显示/隐藏
/// 
/// 【生命周期】
/// - onInit: 初始化时无需特殊处理
/// - onClose: 释放所有TextEditingController
/// 
/// 【使用示例】
/// ```dart
/// // 在页面中使用
/// class LoginPage extends GetView<AuthController> {
///   @override
///   Widget build(BuildContext context) {
///     return Obx(() => Text(controller.isLogin.value ? '登录' : '注册'));
///   }
/// }
/// ```
class AuthController extends GetxController {
  /// 用户仓库实例
  /// 
  /// 【作用】
  /// 提供用户数据的增删改查操作
  /// 
  /// 【使用场景】
  /// - 注册时保存用户信息
  /// - 登录时查询用户
  /// - 检查邮箱是否已注册
  final UserRepository _userRepository = UserRepository();

  /// 邮箱输入控制器
  /// 
  /// 【作用】
  /// 控制邮箱输入框的文本内容
  /// 
  /// 【使用场景】
  /// - 获取用户输入的邮箱
  /// - 表单验证
  /// - 提交登录/注册请求
  /// 
  /// 【注意事项】
  /// 页面销毁时需要dispose，防止内存泄漏
  final emailController = TextEditingController();
  
  /// 密码输入控制器
  /// 
  /// 【作用】
  /// 控制密码输入框的文本内容
  /// 
  /// 【验证规则】
  /// - 必填字段
  /// - 最少6位字符
  /// 
  /// 【安全性】
  /// 密码输入框默认隐藏字符
  /// 可通过isPasswordVisible切换显示状态
  final passwordController = TextEditingController();
  
  /// 确认密码输入控制器
  /// 
  /// 【作用】
  /// 仅在注册模式下使用
  /// 确保用户两次输入的密码一致
  /// 
  /// 【验证规则】
  /// - 必填字段（注册时）
  /// - 必须与passwordController的值一致
  /// 
  /// 【显示时机】
  /// 仅在isLogin为false时显示
  final confirmPasswordController = TextEditingController();
  
  /// 用户名输入控制器
  /// 
  /// 【作用】
  /// 仅在注册模式下使用
  /// 收集用户的用户名
  /// 
  /// 【验证规则】
  /// - 必填字段（注册时）
  /// - 建议长度: 3-20个字符
  /// 
  /// 【显示时机】
  /// 仅在isLogin为false时显示
  final usernameController = TextEditingController();

  /// 密码可见性状态
  /// 
  /// 【作用】
  /// 控制密码输入框的显示/隐藏状态
  /// 
  /// 【值说明】
  /// - true: 显示明文密码
  /// - false: 显示密码占位符（默认）
  /// 
  /// 【使用场景】
  /// 用户点击密码框右侧的眼睛图标时切换
  final isPasswordVisible = false.obs;
  
  /// 确认密码可见性状态
  /// 
  /// 【作用】
  /// 控制确认密码输入框的显示/隐藏状态
  /// 
  /// 【值说明】
  /// - true: 显示明文密码
  /// - false: 显示密码占位符（默认）
  /// 
  /// 【使用场景】
  /// 仅在注册模式下使用
  final isConfirmPasswordVisible = false.obs;
  
  /// 加载状态
  /// 
  /// 【作用】
  /// 控制提交按钮的加载状态
  /// 
  /// 【值说明】
  /// - true: 正在处理请求，显示加载动画
  /// - false: 空闲状态，可以提交表单
  /// 
  /// 【使用场景】
  /// - 点击登录/注册按钮后设为true
  /// - 请求完成后设为false
  final isLoading = false.obs;
  
  /// 是否为登录模式
  /// 
  /// 【作用】
  /// 控制页面显示登录表单还是注册表单
  /// 
  /// 【值说明】
  /// - true: 登录模式（默认）
  /// - false: 注册模式
  /// 
  /// 【影响范围】
  /// - 标题文字（"欢迎回来" / "创建账号"）
  /// - 显示的字段（注册时多显示用户名和确认密码）
  /// - 提交按钮文字（"登录" / "注册"）
  /// - 底部切换文字
  final isLogin = true.obs;

  /// 表单Key
  /// 
  /// 【作用】
  /// 用于Form组件的全局标识
  /// 
  /// 【使用场景】
  /// - 触发表单验证: formKey.currentState!.validate()
  /// - 重置表单: formKey.currentState!.reset()
  /// - 保存表单: formKey.currentState!.save()
  /// 
  /// 【注意事项】
  /// 必须与Form组件的key属性绑定
  final formKey = GlobalKey<FormState>();

  /// 控制器销毁时的清理工作
  /// 
  /// 【作用】
  /// 释放所有TextEditingController，防止内存泄漏
  /// 
  /// 【调用时机】
  /// 当使用Get.delete()删除控制器或页面销毁时自动调用
  /// 
  /// 【注意事项】
  /// 必须调用super.onClose()确保父类清理工作正常执行
  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    usernameController.dispose();
    super.onClose();
  }

  /// 切换密码可见性
  /// 
  /// 【作用】
  /// 切换密码输入框的明文/密文显示状态
  /// 
  /// 【使用场景】
  /// 用户点击密码框右侧的眼睛图标
  /// 
  /// 【效果】
  /// - 图标在"可见"和"不可见"之间切换
  /// - 密码字符在明文和密文之间切换
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  /// 切换确认密码可见性
  /// 
  /// 【作用】
  /// 切换确认密码输入框的明文/密文显示状态
  /// 
  /// 【使用场景】
  /// 用户点击确认密码框右侧的眼睛图标（仅在注册模式下）
  /// 
  /// 【效果】
  /// - 图标在"可见"和"不可见"之间切换
  /// - 密码字符在明文和密文之间切换
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  /// 切换登录/注册模式
  /// 
  /// 【作用】
  /// 在登录和注册模式之间切换
  /// 
  /// 【使用场景】
  /// 用户点击底部的"没有账号？立即注册"或"已有账号？立即登录"按钮
  /// 
  /// 【效果】
  /// - 切换标题文字
  /// - 显示/隐藏额外的表单字段
  /// - 切换提交按钮文字
  /// - 清空已输入的内容（可选）
  void toggleAuthMode() {
    isLogin.value = !isLogin.value;
  }

  /// 提交表单
  /// 
  /// 【作用】
  /// 处理登录或注册的提交逻辑
  /// 
  /// 【流程】
  /// 1. 验证表单
  /// 2. 设置加载状态
  /// 3. 根据模式执行登录或注册
  /// 4. 处理结果和错误
  /// 5. 重置加载状态
  /// 
  /// 【返回值】
  /// 无返回值，通过路由跳转和Toast提示反馈结果
  /// 
  /// 【错误处理】
  /// 捕获所有异常并通过Snackbar显示错误信息
  /// 
  /// 【使用示例】
  /// ```dart
  /// ElevatedButton(
  ///   onPressed: controller.submit,
  ///   child: Text('提交'),
  /// )
  /// ```
  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      if (isLogin.value) {
        await _login();
      } else {
        await _register();
      }
    } catch (e) {
      Get.snackbar('错误', '操作失败: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// 登录
  /// 
  /// 【作用】
  /// 执行用户登录逻辑
  /// 
  /// 【流程】
  /// 1. 验证用户凭据（预留接口）
  /// 2. 显示成功提示
  /// 3. 跳转到主页
  /// 
  /// 【注意事项】
  /// 当前为示例实现，实际项目需要：
  /// - 调用后端API验证用户
  /// - 保存登录状态和Token
  /// - 处理登录失败的情况
  /// 
  /// 【扩展建议】
  /// - 添加记住密码功能
  /// - 添加第三方登录
  /// - 添加验证码登录
  Future<void> _login() async {
    Get.snackbar('成功', '登录成功');
    Get.offAllNamed(Routes.home);
  }

  /// 注册
  /// 
  /// 【作用】
  /// 执行用户注册逻辑
  /// 
  /// 【流程】
  /// 1. 检查邮箱是否已被注册
  /// 2. 创建用户模型
  /// 3. 保存用户到本地数据库
  /// 4. 显示成功提示
  /// 5. 跳转到主页
  /// 
  /// 【参数】
  /// 无参数，从controller中获取输入值
  /// 
  /// 【返回值】
  /// 无返回值，通过路由跳转和Toast提示反馈结果
  /// 
  /// 【错误处理】
  /// - 邮箱已存在：显示错误提示
  /// - 其他错误：由submit方法统一处理
  /// 
  /// 【注意事项】
  /// 当前为本地注册，实际项目需要：
  /// - 调用后端API创建用户
  /// - 发送验证邮件
  /// - 处理网络错误
  Future<void> _register() async {
    final existingUser = await _userRepository.getUserByEmail(emailController.text);
    if (existingUser != null) {
      Get.snackbar('错误', '邮箱已被注册');
      return;
    }

    final user = UserModel()
      ..username = usernameController.text
      ..email = emailController.text;

    await _userRepository.saveUser(user);
    Get.snackbar('成功', '注册成功');
    Get.offAllNamed(Routes.home);
  }
}

/// 登录页视图
/// 
/// 【作用】
/// 渲染登录/注册页面的UI界面
/// 
/// 【设计风格】
/// - Tailwind风格的现代UI
/// - 渐变色主题（Indigo色系）
/// - 圆角卡片和阴影效果
/// - 响应式布局
/// 
/// 【组件结构】
/// - 顶部Logo和标题
/// - 表单区域（邮箱、密码、用户名等）
/// - 主操作按钮（登录/注册）
/// - 模式切换链接
/// 
/// 【状态管理】
/// 使用GetView<AuthController>自动获取控制器
/// 使用Obx包裹需要响应式更新的组件
/// 
/// 【使用示例】
/// ```dart
/// // 在路由中使用
/// GetPage(
///   name: Routes.login,
///   page: () => const LoginPage(),
///   binding: BindingsBuilder(() {
///     Get.lazyPut(() => AuthController());
///   }),
/// )
/// ```
class LoginPage extends GetView<AuthController> {
  /// 构造函数
  /// 
  /// 【参数】
  /// - key: Widget的标识key（可选）
  const LoginPage({super.key});

  /// 构建UI
  /// 
  /// 【作用】
  /// 构建登录/注册页面的完整UI
  /// 
  /// 【布局结构】
  /// Scaffold
  /// └── SafeArea
  ///     └── SingleChildScrollView（支持滚动）
  ///         └── Form（表单验证）
  ///             ├── Logo图标
  ///             ├── 标题和副标题
  ///             ├── 表单字段（动态显示）
  ///             ├── 提交按钮
  ///             └── 模式切换链接
  /// 
  /// 【响应式更新】
  /// 使用Obx包裹需要响应式更新的部分：
  /// - 标题文字
  /// - 表单字段显示/隐藏
  /// - 按钮加载状态
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 48),
                Container(
                  width: 80,
                  height: 80,
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF6366F1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.lock_outline,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                Obx(() => Text(
                      controller.isLogin.value ? '欢迎回来' : '创建账号',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    )),
                const SizedBox(height: 8),
                Obx(() => Text(
                      controller.isLogin.value ? '登录您的账号继续' : '填写以下信息注册',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                      ),
                    )),
                const SizedBox(height: 32),
                Obx(() => Column(
                      children: [
                        if (!controller.isLogin.value) ...[
                          _buildInputField(
                            controller: controller.usernameController,
                            labelText: '用户名',
                            prefixIcon: Icons.person_outline,
                            validator: (value) => value?.isEmpty == true ? '请输入用户名' : null,
                          ),
                          const SizedBox(height: 16),
                        ],
                        _buildInputField(
                          controller: controller.emailController,
                          labelText: '邮箱',
                          prefixIcon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) return '请输入邮箱';
                            if (!value.isValidEmail) return '请输入有效的邮箱';
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildPasswordField(
                          controller: controller.passwordController,
                          labelText: '密码',
                          isVisible: controller.isPasswordVisible.value,
                          onToggle: controller.togglePasswordVisibility,
                          validator: (value) {
                            if (value == null || value.isEmpty) return '请输入密码';
                            if (value.length < 6) return '密码至少6位';
                            return null;
                          },
                        ),
                        if (!controller.isLogin.value) ...[
                          const SizedBox(height: 16),
                          _buildPasswordField(
                            controller: controller.confirmPasswordController,
                            labelText: '确认密码',
                            isVisible: controller.isConfirmPasswordVisible.value,
                            onToggle: controller.toggleConfirmPasswordVisibility,
                            validator: (value) {
                              if (value == null || value.isEmpty) return '请确认密码';
                              if (value != controller.passwordController.text) {
                                return '两次密码不一致';
                              }
                              return null;
                            },
                          ),
                        ],
                      ],
                    )),
                const SizedBox(height: 24),
                Obx(() => _buildPrimaryButton(
                      text: controller.isLogin.value ? '登录' : '注册',
                      isLoading: controller.isLoading.value,
                      onPressed: controller.submit,
                    )),
                const SizedBox(height: 16),
                Obx(() => controller.isLogin.value
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildTextButton(
                            text: '忘记密码？',
                            onPressed: () => Get.to(() => const ForgotPasswordPage()),
                          ),
                          _buildTextButton(
                            text: '验证码登录',
                            onPressed: () => Get.to(() => const PhoneLoginPage()),
                          ),
                        ],
                      )
                    : _buildTextButton(
                        text: '已有账号？立即登录',
                        onPressed: controller.toggleAuthMode,
                      )),
                const SizedBox(height: 8),
                Obx(() => controller.isLogin.value
                    ? Container()
                    : _buildTextButton(
                        text: '没有账号？立即注册',
                        onPressed: controller.toggleAuthMode,
                      )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 构建输入框
  /// 
  /// 【作用】
  /// 创建统一风格的文本输入框
  /// 
  /// 【参数】
  /// - controller: 文本控制器，管理输入内容
  /// - labelText: 标签文字，显示在输入框内
  /// - prefixIcon: 前置图标
  /// - keyboardType: 键盘类型（可选）
  /// - validator: 验证函数（可选）
  /// 
  /// 【返回值】
  /// 返回一个Container包裹的TextFormField
  /// 
  /// 【样式特点】
  /// - 白色背景
  /// - 圆角边框
  /// - 轻微阴影
  /// - 聚焦时显示主题色边框
  /// 
  /// 【使用示例】
  /// ```dart
  /// _buildInputField(
  ///   controller: emailController,
  ///   labelText: '邮箱',
  ///   prefixIcon: Icons.email,
  ///   keyboardType: TextInputType.emailAddress,
  ///   validator: (value) => value?.isEmpty == true ? '必填' : null,
  /// )
  /// ```
  Widget _buildInputField({
    required TextEditingController controller,
    required String labelText,
    required IconData prefixIcon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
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
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: labelText,
          prefixIcon: Icon(prefixIcon, color: const Color(0xFF9CA3AF)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF6366F1), width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  /// 构建密码输入框
  /// 
  /// 【作用】
  /// 创建带显示/隐藏切换功能的密码输入框
  /// 
  /// 【参数】
  /// - controller: 文本控制器
  /// - labelText: 标签文字
  /// - isVisible: 是否显示明文
  /// - onToggle: 切换可见性的回调
  /// - validator: 验证函数（可选）
  /// 
  /// 【返回值】
  /// 返回一个Container包裹的TextFormField
  /// 
  /// 【特殊功能】
  /// - 右侧显示眼睛图标
  /// - 点击图标切换密码可见性
  /// - obscureText根据isVisible动态变化
  /// 
  /// 【使用示例】
  /// ```dart
  /// _buildPasswordField(
  ///   controller: passwordController,
  ///   labelText: '密码',
  ///   isVisible: isPasswordVisible.value,
  ///   onToggle: togglePasswordVisibility,
  ///   validator: (value) => value!.length < 6 ? '密码太短' : null,
  /// )
  /// ```
  Widget _buildPasswordField({
    required TextEditingController controller,
    required String labelText,
    required bool isVisible,
    required VoidCallback onToggle,
    String? Function(String?)? validator,
  }) {
    return Container(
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
      child: TextFormField(
        controller: controller,
        obscureText: !isVisible,
        validator: validator,
        decoration: InputDecoration(
          labelText: labelText,
          prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF9CA3AF)),
          suffixIcon: IconButton(
            icon: Icon(
              isVisible ? Icons.visibility_off : Icons.visibility,
              color: const Color(0xFF9CA3AF),
            ),
            onPressed: onToggle,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF6366F1), width: 2),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  /// 构建主要按钮
  /// 
  /// 【作用】
  /// 创建统一风格的主要操作按钮
  /// 
  /// 【参数】
  /// - text: 按钮文字
  /// - isLoading: 是否显示加载状态
  /// - onPressed: 点击回调
  /// 
  /// 【返回值】
  /// 返回一个Container包裹的Material按钮
  /// 
  /// 【样式特点】
  /// - Indigo主题色背景
  /// - 白色文字
  /// - 圆角边框
  /// - 带阴影的立体效果
  /// - 加载时显示CircularProgressIndicator
  /// 
  /// 【交互】
  /// - 点击时有水波纹效果
  /// - 加载时禁用点击
  /// 
  /// 【使用示例】
  /// ```dart
  /// _buildPrimaryButton(
  ///   text: '登录',
  ///   isLoading: false,
  ///   onPressed: () => print('点击了按钮'),
  /// )
  /// ```
  Widget _buildPrimaryButton({
    required String text,
    required bool isLoading,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF6366F1),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(12),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(
                    text,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  /// 构建文本按钮
  /// 
  /// 【作用】
  /// 创建用于次要操作的文本链接按钮
  /// 
  /// 【参数】
  /// - text: 按钮文字
  /// - onPressed: 点击回调
  /// 
  /// 【返回值】
  /// 返回一个TextButton组件
  /// 
  /// 【样式特点】
  /// - Indigo主题色文字
  /// - 无背景
  /// - 中等字重
  /// 
  /// 【使用场景】
  /// - "忘记密码"链接
  /// - "立即注册"链接
  /// - 其他次要操作
  /// 
  /// 【使用示例】
  /// ```dart
  /// _buildTextButton(
  ///   text: '忘记密码？',
  ///   onPressed: () => Get.toNamed(Routes.forgotPassword),
  /// )
  /// ```
  Widget _buildTextButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF6366F1),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
