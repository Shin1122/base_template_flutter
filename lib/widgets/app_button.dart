/// 通用按钮组件
/// 
/// ## 文件说明
/// 本文件定义了一个高度可定制的无样式基础按钮组件 [AppButton]。
/// 该组件不预设任何样式，完全由调用者控制外观，适用于需要自定义样式的场景。
/// 
/// ## 设计理念
/// - **无样式设计**：组件本身不包含任何默认样式，完全依赖外部传入
/// - **高度可定制**：支持自定义宽度、高度、内边距、外边距、装饰等
/// - **状态管理**：内置加载状态和禁用状态支持
/// - **响应式交互**：使用 InkWell 提供水波纹点击效果
/// 
/// ## 主要功能
/// 1. 支持任意 Widget 作为按钮内容
/// 2. 提供便捷的文字按钮和图标按钮构造函数
/// 3. 内置加载动画（CircularProgressIndicator）
/// 4. 支持禁用状态，禁用时自动禁用点击
/// 5. 完全自定义的装饰样式
/// 
/// ## 使用示例
/// 
/// ### 基础用法
/// ```dart
/// AppButton(
///   child: Text('点击我'),
///   onPressed: () {
///     print('按钮被点击');
///   },
///   color: Colors.blue,
///   borderRadius: BorderRadius.circular(8),
///   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
/// )
/// ```
/// 
/// ### 文字按钮
/// ```dart
/// AppButton.text(
///   text: '登录',
///   style: TextStyle(color: Colors.white, fontSize: 16),
///   onPressed: () => handleLogin(),
///   color: Colors.blue,
///   borderRadius: BorderRadius.circular(24),
///   width: double.infinity,
///   height: 48,
/// )
/// ```
/// 
/// ### 图标按钮
/// ```dart
/// AppButton.icon(
///   icon: Icons.add,
///   iconSize: 24,
///   iconColor: Colors.white,
///   onPressed: () => addItem(),
///   color: Colors.green,
///   borderRadius: BorderRadius.circular(50),
///   width: 56,
///   height: 56,
/// )
/// ```
/// 
/// ### 加载状态
/// ```dart
/// AppButton(
///   child: Text('提交'),
///   isLoading: true, // 显示加载动画
///   onPressed: null, // 加载时自动禁用
///   color: Colors.blue,
/// )
/// ```
/// 
/// ### 禁用状态
/// ```dart
/// AppButton(
///   child: Text('下一步'),
///   isDisabled: !formValid, // 表单验证未通过时禁用
///   onPressed: () => nextStep(),
///   color: formValid ? Colors.blue : Colors.grey,
/// )
/// ```
/// 
/// ### 自定义装饰
/// ```dart
/// AppButton(
///   child: Text('渐变按钮'),
///   onPressed: () {},
///   decoration: BoxDecoration(
///     gradient: LinearGradient(
///       colors: [Colors.blue, Colors.purple],
///     ),
///     borderRadius: BorderRadius.circular(8),
///     boxShadow: [
///       BoxShadow(
///         color: Colors.black26,
///         blurRadius: 8,
///         offset: Offset(0, 2),
///       ),
///     ],
///   ),
/// )
/// ```
/// 
/// ## 配合控制器使用
/// ```dart
/// class MyController extends GetxController {
///   final buttonController = AppButtonController();
///   
///   Future<void> submit() async {
///     await buttonController.executeWithLoading(() async {
///       // 执行异步操作
///       await apiService.submit();
///     });
///   }
/// }
/// 
/// // 在 UI 中
/// GetBuilder<MyController>(
///   builder: (controller) => AppButton(
///     child: Text('提交'),
///     isLoading: controller.buttonController.isLoading.value,
///     onPressed: controller.submit,
///   ),
/// )
/// ```
/// 
/// ## 注意事项
/// - 当 [isLoading] 为 true 时，按钮会自动禁用点击并显示加载动画
/// - 当 [isDisabled] 为 true 时，按钮仅禁用点击，不显示加载动画
/// - [decoration] 和 [color]/[borderRadius]/[border] 同时存在时，[decoration] 优先
/// - 建议配合 [AppButtonController] 管理加载状态
/// 
/// ## 相关文件
/// - [AppTextField]：通用输入框组件
/// - [AppButtonController]：按钮状态控制器
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 通用按钮组件
/// 
/// 一个高度可定制的无样式按钮组件，支持加载状态、禁用状态和完全自定义的装饰。
/// 
/// ## 构造函数
/// - [AppButton]：默认构造函数，接受任意 Widget 作为内容
/// - [AppButton.text]：便捷构造函数，创建文字按钮
/// - [AppButton.icon]：便捷构造函数，创建图标按钮
/// 
/// ## 核心特性
/// - 无预设样式，完全由外部控制
/// - 内置加载状态支持
/// - 支持禁用状态
/// - InkWell 水波纹点击效果
/// - 支持自定义装饰（BoxDecoration）
class AppButton extends StatelessWidget {
  /// 按钮内容组件
  /// 
  /// 可以是任意 Widget，如 Text、Icon、Row 等。
  /// 当 [isLoading] 为 true 时，此内容会被加载动画替换。
  /// 
  /// 示例：
  /// ```dart
  /// AppButton(
  ///   child: Row(
  ///     mainAxisSize: MainAxisSize.min,
  ///     children: [
  ///       Icon(Icons.download),
  ///       SizedBox(width: 8),
  ///       Text('下载'),
  ///     ],
  ///   ),
  ///   onPressed: () {},
  /// )
  /// ```
  final Widget child;
  
  /// 点击回调函数
  /// 
  /// 当按钮被点击时触发。
  /// 如果为 null，或者 [isLoading] 为 true，或者 [isDisabled] 为 true，则按钮不可点击。
  /// 
  /// 示例：
  /// ```dart
  /// onPressed: () {
  ///   // 处理点击事件
  ///   handleSubmit();
  /// }
  /// ```
  final VoidCallback? onPressed;
  
  /// 是否处于加载状态
  /// 
  /// 当为 true 时：
  /// - 按钮自动禁用点击
  /// - 内容区域显示 CircularProgressIndicator 加载动画
  /// 
  /// 默认值：false
  /// 
  /// 示例：
  /// ```dart
  /// // 配合状态管理使用
  /// AppButton(
  ///   child: Text('提交'),
  ///   isLoading: controller.isSubmitting,
  ///   onPressed: controller.isSubmitting ? null : controller.submit,
  /// )
  /// ```
  final bool isLoading;
  
  /// 是否禁用按钮
  /// 
  /// 当为 true 时：
  /// - 按钮禁用点击
  /// - 不显示加载动画（与 [isLoading] 的区别）
  /// 
  /// 默认值：false
  /// 
  /// 示例：
  /// ```dart
  /// // 表单验证未通过时禁用
  /// AppButton(
  ///   child: Text('下一步'),
  ///   isDisabled: !formKey.currentState!.validate(),
  ///   onPressed: () => nextStep(),
  /// )
  /// ```
  final bool isDisabled;
  
  /// 按钮宽度
  /// 
  /// 可以设置为固定值或 double.infinity（占满父容器宽度）。
  /// 如果为 null，则根据内容自适应。
  /// 
  /// 示例：
  /// ```dart
  /// width: double.infinity, // 占满宽度
  /// width: 200, // 固定宽度
  /// width: null, // 自适应内容
  /// ```
  final double? width;
  
  /// 按钮高度
  /// 
  /// 建议设置固定高度以保证 UI 一致性。
  /// 如果为 null，则根据内容自适应。
  /// 
  /// 常用值：
  /// - 48.0：标准按钮高度
  /// - 40.0：小型按钮
  /// - 56.0：大型按钮
  final double? height;
  
  /// 内边距
  /// 
  /// 按钮内容与边框之间的距离。
  /// 
  /// 示例：
  /// ```dart
  /// padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  /// padding: EdgeInsets.all(16),
  /// padding: EdgeInsets.only(left: 24, right: 24),
  /// ```
  final EdgeInsetsGeometry? padding;
  
  /// 外边距
  /// 
  /// 按钮与父容器之间的距离。
  /// 
  /// 示例：
  /// ```dart
  /// margin: EdgeInsets.symmetric(horizontal: 16),
  /// margin: EdgeInsets.only(top: 8),
  /// ```
  final EdgeInsetsGeometry? margin;
  
  /// 装饰器
  /// 
  /// 用于自定义按钮的外观，如渐变、阴影、边框等。
  /// 如果同时设置了 [decoration] 和 [color]/[borderRadius]/[border]，
  /// 则 [decoration] 优先。
  /// 
  /// 示例：
  /// ```dart
  /// decoration: BoxDecoration(
  ///   gradient: LinearGradient(
  ///     colors: [Colors.blue, Colors.purple],
  ///   ),
  ///   borderRadius: BorderRadius.circular(8),
  ///   boxShadow: [
  ///     BoxShadow(
  ///       color: Colors.black26,
  ///       blurRadius: 8,
  ///       offset: Offset(0, 2),
  ///     ),
  ///   ],
  /// ),
  /// ```
  final Decoration? decoration;
  
  /// 背景色
  /// 
  /// 按钮的纯色背景。
  /// 如果需要渐变背景，请使用 [decoration] 参数。
  /// 
  /// 示例：
  /// ```dart
  /// color: Colors.blue,
  /// color: Theme.of(context).primaryColor,
  /// ```
  final Color? color;
  
  /// 圆角半径
  /// 
  /// 按钮的圆角大小。
  /// 
  /// 常用值：
  /// - BorderRadius.circular(4)：小圆角
  /// - BorderRadius.circular(8)：中等圆角
  /// - BorderRadius.circular(24)：大圆角（胶囊形状）
  /// - BorderRadius.circular(50)：圆形按钮
  final BorderRadius? borderRadius;
  
  /// 边框
  /// 
  /// 按钮的边框样式。
  /// 
  /// 示例：
  /// ```dart
  /// border: Border.all(
  ///   color: Colors.blue,
  ///   width: 1,
  /// ),
  /// ```
  final Border? border;
  
  /// 是否启用点击反馈
  /// 
  /// 当为 true 时，点击按钮会有触觉反馈（震动）。
  /// 
  /// 默认值：true
  final bool enableFeedback;

  /// 默认构造函数
  /// 
  /// 创建一个自定义内容的按钮。
  /// 
  /// [child] 是必需参数，可以是任意 Widget。
  /// 其他参数都是可选的，用于自定义按钮外观和行为。
  /// 
  /// 示例：
  /// ```dart
  /// AppButton(
  ///   child: Row(
  ///     children: [
  ///       Icon(Icons.favorite),
  ///       Text('收藏'),
  ///     ],
  ///   ),
  ///   onPressed: () => addToFavorites(),
  ///   color: Colors.red,
  ///   borderRadius: BorderRadius.circular(8),
  /// )
  /// ```
  const AppButton({
    super.key,
    required this.child,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.decoration,
    this.color,
    this.borderRadius,
    this.border,
    this.enableFeedback = true,
  });

  /// 文字按钮构造函数
  /// 
  /// 便捷构造函数，用于创建纯文字按钮。
  /// 内部会自动创建一个 Text Widget 作为 [child]。
  /// 
  /// [text] 是按钮显示的文字。
  /// [style] 是文字样式，如颜色、大小、粗细等。
  /// 
  /// 示例：
  /// ```dart
  /// AppButton.text(
  ///   text: '登录',
  ///   style: TextStyle(
  ///     color: Colors.white,
  ///     fontSize: 16,
  ///     fontWeight: FontWeight.bold,
  ///   ),
  ///   onPressed: () => handleLogin(),
  ///   color: Colors.blue,
  ///   width: double.infinity,
  ///   height: 48,
  /// )
  /// ```
  AppButton.text({
    super.key,
    required String text,
    TextStyle? style,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.decoration,
    this.color,
    this.borderRadius,
    this.border,
    this.enableFeedback = true,
  })  : child = _TextChild(text: text, style: style);

  /// 图标按钮构造函数
  /// 
  /// 便捷构造函数，用于创建纯图标按钮。
  /// 内部会自动创建一个 Icon Widget 作为 [child]。
  /// 
  /// [icon] 是图标数据（Icons 类中的图标）。
  /// [iconSize] 是图标大小。
  /// [iconColor] 是图标颜色。
  /// 
  /// 示例：
  /// ```dart
  /// AppButton.icon(
  ///   icon: Icons.add,
  ///   iconSize: 32,
  ///   iconColor: Colors.white,
  ///   onPressed: () => addItem(),
  ///   color: Colors.green,
  ///   borderRadius: BorderRadius.circular(50),
  ///   width: 56,
  ///   height: 56,
  /// )
  /// ```
  AppButton.icon({
    super.key,
    required IconData icon,
    double? iconSize,
    Color? iconColor,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.decoration,
    this.color,
    this.borderRadius,
    this.border,
    this.enableFeedback = true,
  })  : child = _IconChild(icon: icon, iconSize: iconSize, iconColor: iconColor);

  /// 构建按钮组件
  /// 
  /// 组件结构：
  /// ```
  /// Container (外层容器，设置 margin 和尺寸)
  /// └── Material (提供 InkWell 的基础)
  ///     └── InkWell (水波纹点击效果)
  ///         └── Container (内层容器，设置 decoration 和 padding)
  ///             └── Center (居中内容)
  ///                 └── child / CircularProgressIndicator
  /// ```
  /// 
  /// 当 [isLoading] 为 true 时，显示加载动画；
  /// 否则显示 [child] 内容。
  /// 
  /// 当 [isLoading] 或 [isDisabled] 为 true 时，禁用点击。
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      child: Material(
        color: color ?? Colors.transparent,
        borderRadius: borderRadius,
        child: InkWell(
          onTap: (isLoading || isDisabled) ? null : onPressed,
          borderRadius: borderRadius,
          enableFeedback: enableFeedback,
          child: Container(
            padding: padding,
            decoration: decoration ??
                BoxDecoration(
                  color: color,
                  borderRadius: borderRadius,
                  border: border,
                ),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : child,
            ),
          ),
        ),
      ),
    );
  }
}

/// 文字内容组件
/// 
/// 内部辅助组件，用于 [AppButton.text] 构造函数。
/// 封装 Text Widget，简化文字按钮的创建。
class _TextChild extends StatelessWidget {
  /// 显示的文字内容
  final String text;
  
  /// 文字样式
  /// 
  /// 可以设置颜色、大小、粗细等。
  /// 如果为 null，使用默认文字样式。
  final TextStyle? style;

  const _TextChild({required this.text, this.style});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: style);
  }
}

/// 图标内容组件
/// 
/// 内部辅助组件，用于 [AppButton.icon] 构造函数。
/// 封装 Icon Widget，简化图标按钮的创建。
class _IconChild extends StatelessWidget {
  /// 图标数据
  /// 
  /// 使用 Icons 类中的图标，如 Icons.add、Icons.favorite 等。
  final IconData icon;
  
  /// 图标大小
  /// 
  /// 如果为 null，使用默认图标大小。
  final double? iconSize;
  
  /// 图标颜色
  /// 
  /// 如果为 null，使用默认图标颜色。
  final Color? iconColor;

  const _IconChild({
    required this.icon,
    this.iconSize,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: iconSize, color: iconColor);
  }
}

/// 按钮控制器
/// 
/// 用于管理按钮加载状态的 GetX 控制器。
/// 提供便捷的方法来执行带加载状态的异步操作。
/// 
/// ## 使用场景
/// 当需要在执行异步操作时自动显示加载状态，可以使用此控制器。
/// 
/// ## 使用示例
/// 
/// ### 在控制器中使用
/// ```dart
/// class LoginController extends GetxController {
///   final buttonController = AppButtonController();
///   
///   Future<void> login() async {
///     await buttonController.executeWithLoading(() async {
///       // 执行登录操作
///       await authService.login(username, password);
///       // 登录成功后跳转
///       Get.offAllNamed(Routes.home);
///     });
///   }
/// }
/// ```
/// 
/// ### 在 UI 中使用
/// ```dart
/// GetBuilder<LoginController>(
///   builder: (controller) => AppButton(
///     child: Text('登录'),
///     isLoading: controller.buttonController.isLoading.value,
///     onPressed: controller.login,
///     color: Colors.blue,
///   ),
/// )
/// ```
/// 
/// ### 配合 Obx 使用
/// ```dart
/// Obx(() => AppButton(
///   child: Text('提交'),
///   isLoading: controller.buttonController.isLoading.value,
///   onPressed: controller.submit,
/// ))
/// ```
class AppButtonController extends GetxController {
  /// 加载状态
  /// 
  /// 使用 RxBool 实现，支持响应式更新。
  /// - true：正在加载
  /// - false：加载完成
  /// 
  /// 可以通过 .value 获取当前值，或通过 .value = true/false 设置值。
  final isLoading = false.obs;

  /// 执行带加载状态的操作
  /// 
  /// 自动管理加载状态：
  /// 1. 开始执行前，设置 [isLoading] 为 true
  /// 2. 执行传入的异步操作
  /// 3. 无论成功或失败，最后都将 [isLoading] 设为 false
  /// 
  /// [action] 是要执行的异步操作函数。
  /// 
  /// 示例：
  /// ```dart
  /// await buttonController.executeWithLoading(() async {
  ///   // 执行异步操作
  ///   final result = await apiService.submit();
  ///   // 处理结果
  ///   if (result.success) {
  ///     showToast('提交成功');
  ///   }
  /// });
  /// ```
  /// 
  /// 注意：
  /// - 此方法会捕获所有异常并重新抛出，调用者需要自行处理异常
  /// - 使用 try-finally 确保加载状态一定会被重置
  Future<void> executeWithLoading(Future<void> Function() action) async {
    isLoading.value = true;
    try {
      await action();
    } finally {
      isLoading.value = false;
    }
  }
}
