/// 扩展方法定义文件
/// 
/// 【文件作用】
/// 为String、BuildContext等类型添加便捷的扩展方法
/// 提供常用的验证和Toast提示功能
/// 
/// 【设计理念】
/// - 使用Dart扩展方法特性，为现有类型添加功能
/// - 无需继承即可扩展类型功能
/// - 提供更简洁的调用方式
/// 
/// 【使用示例】
/// ```dart
/// // String验证扩展
/// 'test@example.com'.isValidEmail; // true
/// '13800138000'.isValidPhone; // true
/// 
/// // BuildContext Toast扩展
/// context.showSuccess('操作成功');
/// context.showError('操作失败');
/// ```
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';
import '../constants/app_constants.dart';

/// String类型扩展方法
/// 
/// 【功能】
/// 为String类型添加验证相关的便捷方法
/// 
/// 【使用场景】
/// - 表单验证
/// - 数据格式检查
/// - 输入内容校验
extension StringExtensions on String {
  /// 验证是否为有效邮箱
  /// 
  /// 【返回值】
  /// - true: 符合邮箱格式
  /// - false: 不符合邮箱格式
  /// 
  /// 【验证规则】
  /// - 必须包含@符号
  /// - @前必须有内容
  /// - @后必须有域名
  /// 
  /// 【示例】
  /// ```dart
  /// 'test@example.com'.isValidEmail; // true
  /// 'invalid-email'.isValidEmail; // false
  /// 
  /// // 表单验证中使用
  /// if (!emailController.text.isValidEmail) {
  ///   context.showError('请输入有效的邮箱地址');
  /// }
  /// ```
  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  /// 验证是否为有效手机号
  /// 
  /// 【返回值】
  /// - true: 符合手机号格式
  /// - false: 不符合手机号格式
  /// 
  /// 【验证规则】
  /// - 可选的国际区号前缀（+）
  /// - 至少10位数字
  /// - 允许空格和连字符
  /// 
  /// 【示例】
  /// ```dart
  /// '13800138000'.isValidPhone; // true
  /// '+86 138 0013 8000'.isValidPhone; // true
  /// '123'.isValidPhone; // false
  /// 
  /// // 表单验证中使用
  /// if (!phoneController.text.isValidPhone) {
  ///   context.showError('请输入有效的手机号');
  /// }
  /// ```
  bool get isValidPhone {
    return RegExp(r'^\+?[\d\s-]{10,}$').hasMatch(this);
  }

  /// 判断字符串非空
  /// 
  /// 【返回值】
  /// - true: 字符串不为空
  /// - false: 字符串为空
  /// 
  /// 【说明】
  /// 与原生isNotEmpty功能相同
  /// 提供更语义化的命名
  /// 
  /// 【示例】
  /// ```dart
  /// 'hello'.isNotEmptyOrNull; // true
  /// ''.isNotEmptyOrNull; // false
  /// ```
  bool get isNotEmptyOrNull {
    return isNotEmpty;
  }

  /// 验证是否为有效URL
  /// 
  /// 【返回值】
  /// - true: 符合URL格式
  /// - false: 不符合URL格式
  /// 
  /// 【验证规则】
  /// - 必须以http://或https://开头
  /// - 后面跟有效的域名
  /// 
  /// 【示例】
  /// ```dart
  /// 'https://example.com'.isValidUrl; // true
  /// 'invalid-url'.isValidUrl; // false
  /// ```
  bool get isValidUrl {
    return RegExp(r'^https?:\/\/([\w-]+\.)+[\w-]+(\/[\w- ./?%&=]*)?$').hasMatch(this);
  }

  /// 验证是否为纯数字
  /// 
  /// 【返回值】
  /// - true: 全部为数字
  /// - false: 包含非数字字符
  /// 
  /// 【示例】
  /// ```dart
  /// '123456'.isNumericOnly; // true
  /// '123abc'.isNumericOnly; // false
  /// ```
  bool get isNumericOnly {
    return RegExp(r'^[0-9]+$').hasMatch(this);
  }

  /// 验证是否只包含字母
  /// 
  /// 【返回值】
  /// - true: 只包含字母
  /// - false: 包含非字母字符
  /// 
  /// 【示例】
  /// ```dart
  /// 'Hello'.isAlphaOnly; // true
  /// 'Hello123'.isAlphaOnly; // false
  /// ```
  bool get isAlphaOnly {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(this);
  }

  /// 验证是否只包含字母和数字
  /// 
  /// 【返回值】
  /// - true: 只包含字母和数字
  /// - false: 包含其他字符
  /// 
  /// 【示例】
  /// ```dart
  /// 'Hello123'.isAlphanumericOnly; // true
  /// 'Hello 123'.isAlphanumericOnly; // false
  /// ```
  bool get isAlphanumericOnly {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }

  /// 首字母大写
  /// 
  /// 【返回值】
  /// 返回首字母大写的字符串
  /// 
  /// 【示例】
  /// ```dart
  /// 'hello'.capitalize; // 'Hello'
  /// 'HELLO'.capitalize; // 'Hello'
  /// ```
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  /// 移除所有空格
  /// 
  /// 【返回值】
  /// 返回移除所有空格后的字符串
  /// 
  /// 【示例】
  /// ```dart
  /// 'hello world'.removeAllSpaces; // 'helloworld'
  /// ```
  String get removeAllSpaces {
    return replaceAll(' ', '');
  }

  /// 转换为手机号格式（隐藏中间4位）
  /// 
  /// 【返回值】
  /// 返回格式化后的手机号
  /// 
  /// 【示例】
  /// ```dart
  /// '13800138000'.toPhoneFormat; // '138****8000'
  /// ```
  String get toPhoneFormat {
    if (length != 11) return this;
    return '${substring(0, 3)}****${substring(7)}';
  }
}

/// BuildContext扩展方法
/// 
/// 【功能】
/// 为BuildContext添加Toast提示相关的便捷方法
/// 
/// 【使用场景】
/// - 显示操作结果
/// - 显示错误提示
/// - 显示警告信息
/// 
/// 【注意事项】
/// 需要在MaterialApp外包裹OKToast组件
extension BuildContextExtensions on BuildContext {
  /// 显示成功提示
  /// 
  /// 【参数】
  /// - message: 提示消息内容
  /// 
  /// 【样式】
  /// - 背景色: 绿色
  /// - 文字色: 白色
  /// - 位置: 底部
  /// 
  /// 【示例】
  /// ```dart
  /// // 保存成功
  /// context.showSuccess('保存成功');
  /// 
  /// // 登录成功
  /// context.showSuccess('登录成功');
  /// ```
  void showSuccess(String message) {
    showToast(
      message,
      context: this,
      position: ToastPosition.bottom,
      backgroundColor: AppColors.success,
      textStyle: const TextStyle(color: Colors.white),
    );
  }

  /// 显示错误提示
  /// 
  /// 【参数】
  /// - message: 错误消息内容
  /// 
  /// 【样式】
  /// - 背景色: 红色
  /// - 文字色: 白色
  /// - 位置: 底部
  /// 
  /// 【示例】
  /// ```dart
  /// // 网络错误
  /// context.showError('网络连接失败');
  /// 
  /// // 操作失败
  /// context.showError('操作失败，请重试');
  /// ```
  void showError(String message) {
    showToast(
      message,
      context: this,
      position: ToastPosition.bottom,
      backgroundColor: AppColors.error,
      textStyle: const TextStyle(color: Colors.white),
    );
  }

  /// 显示警告提示
  /// 
  /// 【参数】
  /// - message: 警告消息内容
  /// 
  /// 【样式】
  /// - 背景色: 橙色
  /// - 文字色: 白色
  /// - 位置: 底部
  /// 
  /// 【示例】
  /// ```dart
  /// // 网络警告
  /// context.showWarning('网络不稳定，请检查网络连接');
  /// 
  /// // 操作警告
  /// context.showWarning('此操作不可撤销');
  /// ```
  void showWarning(String message) {
    showToast(
      message,
      context: this,
      position: ToastPosition.bottom,
      backgroundColor: AppColors.warning,
      textStyle: const TextStyle(color: Colors.white),
    );
  }

  /// 显示普通提示
  /// 
  /// 【参数】
  /// - message: 提示消息内容
  /// 
  /// 【样式】
  /// - 背景色: 黑色半透明
  /// - 文字色: 白色
  /// - 位置: 底部
  /// 
  /// 【示例】
  /// ```dart
  /// context.showInfo('功能开发中');
  /// ```
  void showInfo(String message) {
    showToast(
      message,
      context: this,
      position: ToastPosition.bottom,
      backgroundColor: Colors.black87,
      textStyle: const TextStyle(color: Colors.white),
    );
  }
}

/// num类型扩展方法
/// 
/// 【功能】
/// 为数字类型添加格式化相关的便捷方法
extension NumExtensions on num {
  /// 保留指定小数位数
  /// 
  /// 【参数】
  /// - digits: 小数位数
  /// 
  /// 【返回值】
  /// 返回格式化后的字符串
  /// 
  /// 【示例】
  /// ```dart
  /// 3.14159.toFixed(2); // '3.14'
  /// 3.0.toFixed(2); // '3.00'
  /// ```
  String toFixed(int digits) {
    return toStringAsFixed(digits);
  }

  /// 格式化为货币（人民币）
  /// 
  /// 【返回值】
  /// 返回带人民币符号的字符串
  /// 
  /// 【示例】
  /// ```dart
  /// 99.9.toCurrency(); // '¥99.90'
  /// ```
  String toCurrency() {
    return '¥${toStringAsFixed(2)}';
  }

  /// 格式化为百分比
  /// 
  /// 【参数】
  /// - digits: 小数位数，默认为0
  /// 
  /// 【返回值】
  /// 返回带百分号的字符串
  /// 
  /// 【示例】
  /// ```dart
  /// 0.856.toPercentage(); // '86%'
  /// 0.856.toPercentage(1); // '85.6%'
  /// ```
  String toPercentage([int digits = 0]) {
    return '${(this * 100).toStringAsFixed(digits)}%';
  }
}

/// List类型扩展方法
/// 
/// 【功能】
/// 为List类型添加便捷方法
extension ListExtensions<T> on List<T> {
  /// 安全获取指定索引的元素
  /// 
  /// 【参数】
  /// - index: 索引值
  /// 
  /// 【返回值】
  /// 返回指定索引的元素，如果索引越界则返回null
  /// 
  /// 【示例】
  /// ```dart
  /// [1, 2, 3].getOrNull(1); // 2
  /// [1, 2, 3].getOrNull(5); // null
  /// ```
  T? getOrNull(int index) {
    if (index < 0 || index >= length) return null;
    return this[index];
  }

  /// 判断列表是否为空或null
  /// 
  /// 【返回值】
  /// - true: 列表为空
  /// - false: 列表不为空
  bool get isNullOrEmpty => isEmpty;

  /// 判断列表是否不为空
  /// 
  /// 【返回值】
  /// - true: 列表不为空
  /// - false: 列表为空
  bool get isNotNullOrEmpty => isNotEmpty;
}
