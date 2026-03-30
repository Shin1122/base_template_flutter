/// Toast配置类
/// 
/// 【文件作用】
/// 封装oktoast库，提供统一的Toast提示样式
/// 确保iOS和Android平台显示一致
/// 
/// 【使用场景】
/// - 显示操作结果提示
/// - 显示错误信息
/// - 显示成功/警告消息
/// 
/// 【设计理念】
/// - 统一Toast样式，保持应用一致性
/// - 提供便捷的静态方法调用
/// - 支持自定义样式
/// 
/// 【注意事项】
/// - 需要在MaterialApp外包裹OKToast组件
/// - Toast显示期间会自动排队
/// - 可设置显示位置和时长
/// 
/// 【使用示例】
/// ```dart
/// // 显示普通Toast
/// OkToastConfig.showToast('操作成功');
/// 
/// // 显示自定义Toast
/// OkToastConfig.showToast(
///   '保存成功',
///   duration: Duration(seconds: 3),
///   position: ToastPosition.center,
/// );
/// 
/// // 关闭所有Toast
/// OkToastConfig.dismissAllToast();
/// ```
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

/// Toast配置类
/// 
/// 提供统一的Toast提示功能
class OkToastConfig {
  /// 私有构造函数，防止实例化
  OkToastConfig._();

  /// 显示Toast提示
  /// 
  /// 【参数】
  /// - message: 显示的消息内容
  /// - context: BuildContext，可选
  /// - duration: 显示时长，默认2秒
  /// - position: 显示位置，默认底部
  /// - textStyle: 文字样式
  /// - backgroundColor: 背景颜色，默认黑色半透明
  /// - radius: 圆角大小，默认8
  /// - onDismiss: 关闭回调
  /// - dismissOtherToast: 是否关闭其他Toast，默认true
  /// - textAlign: 文字对齐方式
  /// 
  /// 【返回值】
  /// 返回ToastFuture对象，可用于手动关闭
  /// 
  /// 【示例】
  /// ```dart
  /// // 基本用法
  /// OkToastConfig.showToast('操作成功');
  /// 
  /// // 自定义样式
  /// OkToastConfig.showToast(
  ///   '保存成功',
  ///   duration: Duration(seconds: 3),
  ///   backgroundColor: Colors.green,
  ///   position: ToastPosition.center,
  /// );
  /// 
  /// // 带关闭回调
  /// OkToastConfig.showToast(
  ///   '即将跳转',
  ///   onDismiss: () {
  ///     Get.toNamed(Routes.home);
  ///   },
  /// );
  /// ```
  static ToastFuture showToast(
    String message, {
    BuildContext? context,
    Duration? duration,
    ToastPosition? position,
    TextStyle? textStyle,
    Color? backgroundColor,
    double? radius,
    VoidCallback? onDismiss,
    bool? dismissOtherToast,
    TextAlign? textAlign,
  }) {
    return showToastWidget(
      _buildToastWidget(message, backgroundColor, textStyle, radius),
      context: context,
      duration: duration ?? const Duration(seconds: 2),
      position: position ?? ToastPosition.bottom,
      onDismiss: onDismiss,
      dismissOtherToast: dismissOtherToast ?? true,
    );
  }

  /// 构建Toast Widget
  /// 
  /// 【内部方法】
  /// 用于构建Toast的UI组件
  /// 
  /// 【参数】
  /// - message: 消息内容
  /// - backgroundColor: 背景颜色
  /// - textStyle: 文字样式
  /// - radius: 圆角大小
  /// 
  /// 【返回值】
  /// 返回构建好的Widget
  static Widget _buildToastWidget(
    String message,
    Color? backgroundColor,
    TextStyle? textStyle,
    double? radius,
  ) {
    return Material(
      /// 背景颜色
      /// 默认黑色半透明
      color: backgroundColor ?? Colors.black87,
      
      /// 圆角
      borderRadius: BorderRadius.circular(radius ?? 8),
      
      /// 阴影效果
      elevation: 4,
      
      child: Padding(
        /// 内边距
        /// 水平16px，垂直10px
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        
        child: Text(
          message,
          /// 文字样式
          /// 默认白色，14号字体
          style: textStyle ?? const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
          /// 文字居中
          textAlign: TextAlign.center,
          /// 最大行数
          maxLines: 3,
          /// 超出部分显示省略号
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  /// 关闭所有Toast
  /// 
  /// 【功能】
  /// 立即关闭当前显示的所有Toast
  /// 
  /// 【使用场景】
  /// - 页面切换时清除Toast
  /// - 需要立即显示新Toast时
  /// 
  /// 【示例】
  /// ```dart
  /// // 关闭所有Toast
  /// OkToastConfig.dismissAllToast();
  /// 
  /// // 关闭后显示新Toast
  /// OkToastConfig.dismissAllToast();
  /// OkToastConfig.showToast('新消息');
  /// ```
  static void dismissAllToast() {
    dismissAllToast();
  }

  /// 显示成功提示
  /// 
  /// 【参数】
  /// - message: 提示消息
  /// - context: BuildContext
  /// 
  /// 【示例】
  /// ```dart
  /// OkToastConfig.showSuccess('保存成功');
  /// ```
  static ToastFuture showSuccess(
    String message, {
    BuildContext? context,
    Duration? duration,
  }) {
    return showToast(
      message,
      context: context,
      duration: duration,
      backgroundColor: Colors.green,
      textStyle: const TextStyle(color: Colors.white, fontSize: 14),
    );
  }

  /// 显示错误提示
  /// 
  /// 【参数】
  /// - message: 错误消息
  /// - context: BuildContext
  /// 
  /// 【示例】
  /// ```dart
  /// OkToastConfig.showError('操作失败');
  /// ```
  static ToastFuture showError(
    String message, {
    BuildContext? context,
    Duration? duration,
  }) {
    return showToast(
      message,
      context: context,
      duration: duration,
      backgroundColor: Colors.red,
      textStyle: const TextStyle(color: Colors.white, fontSize: 14),
    );
  }

  /// 显示警告提示
  /// 
  /// 【参数】
  /// - message: 警告消息
  /// - context: BuildContext
  /// 
  /// 【示例】
  /// ```dart
  /// OkToastConfig.showWarning('请检查网络连接');
  /// ```
  static ToastFuture showWarning(
    String message, {
    BuildContext? context,
    Duration? duration,
  }) {
    return showToast(
      message,
      context: context,
      duration: duration,
      backgroundColor: Colors.orange,
      textStyle: const TextStyle(color: Colors.white, fontSize: 14),
    );
  }
}
