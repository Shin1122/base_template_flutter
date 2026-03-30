/// 通用输入框组件
/// 
/// ## 文件说明
/// 本文件定义了一个高度可定制的无样式基础输入框组件 [AppTextField]。
/// 该组件不预设任何样式，完全由调用者控制外观，适用于需要自定义样式的场景。
/// 
/// ## 设计理念
/// - **无样式设计**：组件本身不包含任何默认样式，完全依赖外部传入
/// - **高度可定制**：支持自定义边框、背景、图标、验证等
/// - **内置功能**：密码可见性切换、表单验证
/// - **响应式交互**：支持焦点管理、键盘类型配置
/// 
/// ## 主要功能
/// 1. 支持多种键盘类型（文本、数字、邮箱、电话等）
/// 2. 内置密码可见性切换功能
/// 3. 支持表单验证
/// 4. 支持多行输入
/// 5. 支持前缀/后缀图标和组件
/// 6. 完全自定义的装饰样式
/// 
/// ## 使用示例
/// 
/// ### 基础用法
/// ```dart
/// AppTextField(
///   controller: textController,
///   hintText: '请输入内容',
///   onChanged: (value) {
///     print('输入内容: $value');
///   },
/// )
/// ```
/// 
/// ### 带标签的输入框
/// ```dart
/// AppTextField(
///   controller: nameController,
///   labelText: '用户名',
///   hintText: '请输入用户名',
///   prefixIcon: Icon(Icons.person),
/// )
/// ```
/// 
/// ### 密码输入框
/// ```dart
/// AppTextField(
///   controller: passwordController,
///   labelText: '密码',
///   hintText: '请输入密码',
///   obscureText: true, // 自动显示密码可见性切换按钮
///   prefixIcon: Icon(Icons.lock),
///   validator: AppTextFieldValidators.password,
/// )
/// ```
/// 
/// ### 带验证的输入框
/// ```dart
/// Form(
///   key: formKey,
///   child: Column(
///     children: [
///       AppTextField(
///         controller: emailController,
///         hintText: '请输入邮箱',
///         keyboardType: TextInputType.emailAddress,
///         validator: AppTextFieldValidators.email,
///       ),
///       AppTextField(
///         controller: phoneController,
///         hintText: '请输入手机号',
///         keyboardType: TextInputType.phone,
///         validator: AppTextFieldValidators.phone,
///       ),
///     ],
///   ),
/// )
/// ```
/// 
/// ### 多行输入框
/// ```dart
/// AppTextField(
///   controller: contentController,
///   hintText: '请输入内容',
///   maxLines: 5,
///   minLines: 3,
/// )
/// ```
/// 
/// ### 自定义样式
/// ```dart
/// AppTextField(
///   controller: controller,
///   hintText: '自定义样式',
///   fillColor: Colors.grey[100],
///   filled: true,
///   border: OutlineInputBorder(
///     borderRadius: BorderRadius.circular(12),
///     borderSide: BorderSide.none,
///   ),
///   contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
/// )
/// ```
/// 
/// ### 带前缀和后缀组件
/// ```dart
/// AppTextField(
///   controller: priceController,
///   hintText: '请输入金额',
///   keyboardType: TextInputType.number,
///   prefix: Text('¥ '),
///   suffix: Text('.00'),
/// )
/// ```
/// 
/// ### 只读输入框
/// ```dart
/// AppTextField(
///   controller: dateController,
///   hintText: '选择日期',
///   readOnly: true,
///   onTap: () async {
///     final date = await showDatePicker(
///       context: context,
///       initialDate: DateTime.now(),
///       firstDate: DateTime(2000),
///       lastDate: DateTime(2100),
///     );
///     if (date != null) {
///       dateController.text = DateFormat('yyyy-MM-dd').format(date);
///     }
///   },
/// )
/// ```
/// 
/// ### 配合焦点管理
/// ```dart
/// class MyPage extends StatefulWidget {
///   @override
///   _MyPageState createState() => _MyPageState();
/// }
/// 
/// class _MyPageState extends State<MyPage> {
///   final FocusNode _focusNode = FocusNode();
///   final TextEditingController _controller = TextEditingController();
///   
///   @override
///   void initState() {
///     super.initState();
///     _focusNode.addListener(() {
///       if (_focusNode.hasFocus) {
///         print('输入框获得焦点');
///       } else {
///         print('输入框失去焦点');
///       }
///     });
///   }
///   
///   @override
///   void dispose() {
///     _focusNode.dispose();
///     _controller.dispose();
///     super.dispose();
///   }
///   
///   @override
///   Widget build(BuildContext context) {
///     return AppTextField(
///       controller: _controller,
///       focusNode: _focusNode,
///       hintText: '焦点管理示例',
///     );
///   }
/// }
/// ```
/// 
/// ## 验证器使用
/// 
/// [AppTextFieldValidators] 提供了常用的验证方法：
/// 
/// ```dart
/// // 必填验证
/// validator: (value) => AppTextFieldValidators.required(value, '用户名'),
/// 
/// // 邮箱验证
/// validator: AppTextFieldValidators.email,
/// 
/// // 密码验证（最少6位）
/// validator: (value) => AppTextFieldValidators.password(value, 6),
/// 
/// // 手机号验证
/// validator: AppTextFieldValidators.phone,
/// ```
/// 
/// ## 注意事项
/// - 当 [obscureText] 为 true 时，自动显示密码可见性切换按钮
/// - [decoration] 参数优先级最高，如果设置了 [decoration]，其他装饰参数将被忽略
/// - 建议配合 Form 组件使用以启用表单验证
/// - 使用 TextEditingController 时，记得在 dispose 中释放
/// 
/// ## 相关文件
/// - [AppButton]：通用按钮组件
/// - [Validators]：验证工具类
/// - [AppTextFieldValidators]：输入框验证器集合
import 'package:flutter/material.dart';
import '../core/utils/validators.dart';

/// 通用输入框组件
/// 
/// 一个高度可定制的无样式输入框组件，支持密码可见性切换、表单验证等功能。
/// 
/// ## 核心特性
/// - 无预设样式，完全由外部控制
/// - 内置密码可见性切换
/// - 支持表单验证
/// - 支持多种键盘类型
/// - 支持多行输入
/// - 支持前缀/后缀组件
class AppTextField extends StatefulWidget {
  /// 文本控制器
  /// 
  /// 用于控制输入框的内容、监听内容变化等。
  /// 
  /// 示例：
  /// ```dart
  /// final controller = TextEditingController();
  /// 
  /// // 设置初始值
  /// controller.text = '初始值';
  /// 
  /// // 监听变化
  /// controller.addListener(() {
  ///   print('当前值: ${controller.text}');
  /// });
  /// 
  /// // 使用后记得释放
  /// controller.dispose();
  /// ```
  final TextEditingController? controller;
  
  /// 焦点节点
  /// 
  /// 用于管理输入框的焦点状态。
  /// 
  /// 示例：
  /// ```dart
  /// final focusNode = FocusNode();
  /// 
  /// // 监听焦点变化
  /// focusNode.addListener(() {
  ///   if (focusNode.hasFocus) {
  ///     print('获得焦点');
  ///   }
  /// });
  /// 
  /// // 手动请求焦点
  /// focusNode.requestFocus();
  /// 
  /// // 手动取消焦点
  /// focusNode.unfocus();
  /// ```
  final FocusNode? focusNode;
  
  /// 提示文字
  /// 
  /// 当输入框为空时显示的灰色提示文字。
  /// 
  /// 示例：
  /// ```dart
  /// hintText: '请输入用户名',
  /// hintText: '手机号/邮箱',
  /// ```
  final String? hintText;
  
  /// 标签文字
  /// 
  /// 显示在输入框上方的标签文字。
  /// 当输入框获得焦点或有内容时，标签会浮动到输入框上方。
  /// 
  /// 示例：
  /// ```dart
  /// labelText: '用户名',
  /// labelText: '密码',
  /// ```
  final String? labelText;
  
  /// 键盘类型
  /// 
  /// 控制弹出的键盘类型，如文本键盘、数字键盘、邮箱键盘等。
  /// 
  /// 常用值：
  /// - TextInputType.text：默认文本键盘
  /// - TextInputType.number：数字键盘
  /// - TextInputType.emailAddress：邮箱键盘（带@符号）
  /// - TextInputType.phone：电话键盘
  /// - TextInputType.url：URL键盘（带/和.com）
  /// - TextInputType.multiline：多行文本键盘
  /// 
  /// 示例：
  /// ```dart
  /// keyboardType: TextInputType.emailAddress,
  /// keyboardType: TextInputType.number,
  /// keyboardType: TextInputType.phone,
  /// ```
  final TextInputType? keyboardType;
  
  /// 是否为密码输入
  /// 
  /// 当为 true 时：
  /// - 输入内容会被隐藏（显示为圆点或星号）
  /// - 自动显示密码可见性切换按钮（眼睛图标）
  /// 
  /// 默认值：false
  /// 
  /// 示例：
  /// ```dart
  /// obscureText: true, // 密码输入框
  /// ```
  final bool obscureText;
  
  /// 是否自动聚焦
  /// 
  /// 当为 true 时，页面加载后自动将焦点设置到此输入框。
  /// 
  /// 默认值：false
  /// 
  /// 示例：
  /// ```dart
  /// autofocus: true, // 页面加载后自动弹出键盘
  /// ```
  final bool autofocus;
  
  /// 是否启用
  /// 
  /// 当为 false 时，输入框禁用，无法输入和点击。
  /// 
  /// 默认值：true
  /// 
  /// 示例：
  /// ```dart
  /// enabled: !isLoading, // 加载时禁用输入
  /// ```
  final bool enabled;
  
  /// 是否只读
  /// 
  /// 当为 true 时，输入框无法输入，但可以点击和选择。
  /// 常用于日期选择、地址选择等场景。
  /// 
  /// 默认值：false
  /// 
  /// 示例：
  /// ```dart
  /// readOnly: true,
  /// onTap: () async {
  ///   final date = await showDatePicker(...);
  ///   controller.text = formatDate(date);
  /// },
  /// ```
  final bool readOnly;
  
  /// 最大行数
  /// 
  /// 输入框的最大行数。
  /// 当设置为 1 时，输入框为单行。
  /// 当设置为大于 1 的值时，输入框为多行。
  /// 
  /// 默认值：1
  /// 
  /// 示例：
  /// ```dart
  /// maxLines: 1, // 单行
  /// maxLines: 5, // 最多5行
  /// maxLines: null, // 无限制（配合 minLines 使用）
  /// ```
  final int maxLines;
  
  /// 最小行数
  /// 
  /// 输入框的最小行数。
  /// 常用于多行输入框，设置初始高度。
  /// 
  /// 示例：
  /// ```dart
  /// minLines: 3, // 初始显示3行
  /// maxLines: 10, // 最多10行
  /// ```
  final int? minLines;
  
  /// 最大长度
  /// 
  /// 输入内容的最大字符数。
  /// 设置后会显示字符计数器。
  /// 
  /// 示例：
  /// ```dart
  /// maxLength: 11, // 手机号最多11位
  /// maxLength: 140, // 微博最多140字
  /// ```
  final int? maxLength;
  
  /// 验证器
  /// 
  /// 用于验证输入内容的函数。
  /// 返回 null 表示验证通过，返回字符串表示错误信息。
  /// 
  /// 示例：
  /// ```dart
  /// validator: (value) {
  ///   if (value == null || value.isEmpty) {
  ///     return '请输入内容';
  ///   }
  ///   if (value.length < 6) {
  ///     return '内容长度不能少于6位';
  ///   }
  ///   return null; // 验证通过
  /// },
  /// ```
  final String? Function(String?)? validator;
  
  /// 内容变化回调
  /// 
  /// 当输入框内容发生变化时触发。
  /// 
  /// 示例：
  /// ```dart
  /// onChanged: (value) {
  ///   print('当前输入: $value');
  ///   // 实时验证
  ///   setState(() {
  ///     isValid = value.length >= 6;
  ///   });
  /// },
  /// ```
  final ValueChanged<String>? onChanged;
  
  /// 提交回调
  /// 
  /// 当用户点击键盘的提交按钮（如"完成"、"搜索"等）时触发。
  /// 
  /// 示例：
  /// ```dart
  /// onSubmitted: (value) {
  ///   // 执行搜索
  ///   search(value);
  /// },
  /// ```
  final ValueChanged<String>? onSubmitted;
  
  /// 编辑完成回调
  /// 
  /// 当用户完成编辑（点击键盘完成按钮）时触发。
  /// 与 [onSubmitted] 的区别是，此回调不接收参数。
  /// 
  /// 示例：
  /// ```dart
  /// onEditingComplete: () {
  ///   // 隐藏键盘
  ///   FocusScope.of(context).unfocus();
  ///   // 提交表单
  ///   submitForm();
  /// },
  /// ```
  final VoidCallback? onEditingComplete;
  
  /// 点击回调
  /// 
  /// 当输入框被点击时触发。
  /// 常用于只读输入框，如日期选择器。
  /// 
  /// 示例：
  /// ```dart
  /// onTap: () {
  ///   // 显示日期选择器
  ///   showDatePicker(...);
  /// },
  /// ```
  final VoidCallback? onTap;
  
  /// 前缀组件
  /// 
  /// 显示在输入框内容前面的组件。
  /// 与 [prefixIcon] 的区别是，[prefix] 是内容的一部分。
  /// 
  /// 示例：
  /// ```dart
  /// prefix: Text('¥ '), // 金额输入框前缀
  /// prefix: Text('+86 '), // 手机号前缀
  /// ```
  final Widget? prefix;
  
  /// 后缀组件
  /// 
  /// 显示在输入框内容后面的组件。
  /// 与 [suffixIcon] 的区别是，[suffix] 是内容的一部分。
  /// 
  /// 示例：
  /// ```dart
  /// suffix: Text('.00'), // 金额后缀
  /// suffix: Text('元'), // 单位后缀
  /// ```
  final Widget? suffix;
  
  /// 前缀图标
  /// 
  /// 显示在输入框左侧的图标。
  /// 
  /// 示例：
  /// ```dart
  /// prefixIcon: Icon(Icons.person), // 用户名图标
  /// prefixIcon: Icon(Icons.lock), // 密码图标
  /// prefixIcon: Icon(Icons.email), // 邮箱图标
  /// ```
  final Widget? prefixIcon;
  
  /// 后缀图标
  /// 
  /// 显示在输入框右侧的图标。
  /// 当 [obscureText] 为 true 时，此参数会被密码可见性切换按钮覆盖。
  /// 
  /// 示例：
  /// ```dart
  /// suffixIcon: Icon(Icons.search), // 搜索图标
  /// suffixIcon: IconButton(
  ///   icon: Icon(Icons.clear),
  ///   onPressed: () => controller.clear(),
  /// ), // 清除按钮
  /// ```
  final Widget? suffixIcon;
  
  /// 输入装饰
  /// 
  /// 完全自定义输入框的装饰样式。
  /// 如果设置了此参数，其他装饰参数（如 [hintText]、[labelText] 等）将被忽略。
  /// 
  /// 示例：
  /// ```dart
  /// decoration: InputDecoration(
  ///   hintText: '自定义装饰',
  ///   filled: true,
  ///   fillColor: Colors.grey[100],
  ///   border: OutlineInputBorder(
  ///     borderRadius: BorderRadius.circular(12),
  ///   ),
  /// ),
  /// ```
  final InputDecoration? decoration;
  
  /// 输入样式
  /// 
  /// 输入文字的样式，如颜色、大小、粗细等。
  /// 
  /// 示例：
  /// ```dart
  /// style: TextStyle(
  ///   fontSize: 16,
  ///   color: Colors.black,
  ///   fontWeight: FontWeight.normal,
  /// ),
  /// ```
  final TextStyle? style;
  
  /// 内边距
  /// 
  /// 输入框内容与边框之间的距离。
  /// 
  /// 示例：
  /// ```dart
  /// contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  /// contentPadding: EdgeInsets.all(16),
  /// ```
  final EdgeInsetsGeometry? contentPadding;
  
  /// 边框
  /// 
  /// 输入框的默认边框样式。
  /// 
  /// 示例：
  /// ```dart
  /// border: OutlineInputBorder(
  ///   borderRadius: BorderRadius.circular(8),
  ///   borderSide: BorderSide(color: Colors.grey),
  /// ),
  /// border: InputBorder.none, // 无边框
  /// ```
  final InputBorder? border;
  
  /// 启用边框
  /// 
  /// 输入框启用但未聚焦时的边框样式。
  /// 
  /// 示例：
  /// ```dart
  /// enabledBorder: OutlineInputBorder(
  ///   borderRadius: BorderRadius.circular(8),
  ///   borderSide: BorderSide(color: Colors.grey),
  /// ),
  /// ```
  final InputBorder? enabledBorder;
  
  /// 聚焦边框
  /// 
  /// 输入框获得焦点时的边框样式。
  /// 
  /// 示例：
  /// ```dart
  /// focusedBorder: OutlineInputBorder(
  ///   borderRadius: BorderRadius.circular(8),
  ///   borderSide: BorderSide(color: Colors.blue, width: 2),
  /// ),
  /// ```
  final InputBorder? focusedBorder;
  
  /// 错误边框
  /// 
  /// 验证失败时的边框样式。
  /// 
  /// 示例：
  /// ```dart
  /// errorBorder: OutlineInputBorder(
  ///   borderRadius: BorderRadius.circular(8),
  ///   borderSide: BorderSide(color: Colors.red),
  /// ),
  /// ```
  final InputBorder? errorBorder;
  
  /// 背景色
  /// 
  /// 输入框的背景颜色。
  /// 需要同时设置 [filled] 为 true 才能生效。
  /// 
  /// 示例：
  /// ```dart
  /// fillColor: Colors.grey[100],
  /// filled: true,
  /// ```
  final Color? fillColor;
  
  /// 是否填充背景
  /// 
  /// 当为 true 时，使用 [fillColor] 填充背景。
  /// 
  /// 默认值：false
  /// 
  /// 示例：
  /// ```dart
  /// filled: true,
  /// fillColor: Colors.grey[100],
  /// ```
  final bool? filled;

  /// 构造函数
  /// 
  /// 创建一个可定制的输入框组件。
  /// 所有参数都是可选的，用于自定义输入框外观和行为。
  /// 
  /// 示例：
  /// ```dart
  /// AppTextField(
  ///   controller: controller,
  ///   hintText: '请输入内容',
  ///   onChanged: (value) => print(value),
  /// )
  /// ```
  const AppTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.hintText,
    this.labelText,
    this.keyboardType,
    this.obscureText = false,
    this.autofocus = false,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    this.onTap,
    this.prefix,
    this.suffix,
    this.prefixIcon,
    this.suffixIcon,
    this.decoration,
    this.style,
    this.contentPadding,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.fillColor,
    this.filled,
  });

  /// 创建状态
  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

/// 输入框状态类
/// 
/// 管理输入框的内部状态，主要是密码可见性状态。
class _AppTextFieldState extends State<AppTextField> {
  /// 密码可见性状态
  /// 
  /// - true：密码被隐藏（显示为圆点或星号）
  /// - false：密码可见（显示明文）
  /// 
  /// 初始值由 [widget.obscureText] 决定。
  late bool _obscureText;

  /// 初始化状态
  /// 
  /// 将密码可见性状态初始化为 [widget.obscureText] 的值。
  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  /// 切换密码可见性
  /// 
  /// 当用户点击密码可见性切换按钮时调用。
  /// 切换 [_obscureText] 的值并刷新 UI。
  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  /// 构建输入框组件
  /// 
  /// 使用 TextFormField 作为基础组件，支持表单验证。
  /// 
  /// 组件结构：
  /// ```
  /// TextFormField
  /// └── InputDecoration
  ///     ├── hintText / labelText
  ///     ├── prefix / suffix
  ///     ├── prefixIcon
  ///     ├── suffixIcon (密码可见性切换 或 自定义图标)
  ///     ├── border / enabledBorder / focusedBorder / errorBorder
  ///     └── fillColor / filled
  /// ```
  /// 
  /// 当 [widget.obscureText] 为 true 时，自动添加密码可见性切换按钮。
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      keyboardType: widget.keyboardType,
      obscureText: _obscureText,
      autofocus: widget.autofocus,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      maxLength: widget.maxLength,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      onEditingComplete: widget.onEditingComplete,
      onTap: widget.onTap,
      style: widget.style,
      decoration: widget.decoration ??
          InputDecoration(
            hintText: widget.hintText,
            labelText: widget.labelText,
            prefix: widget.prefix,
            suffix: widget.suffix,
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.obscureText
                ? GestureDetector(
                    onTap: _toggleObscureText,
                    child: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                    ),
                  )
                : widget.suffixIcon,
            contentPadding: widget.contentPadding,
            border: widget.border,
            enabledBorder: widget.enabledBorder,
            focusedBorder: widget.focusedBorder,
            errorBorder: widget.errorBorder,
            fillColor: widget.fillColor,
            filled: widget.filled,
          ),
    );
  }
}

/// 输入框验证器集合
/// 
/// 提供常用的输入框验证方法，简化表单验证的编写。
/// 所有方法都返回 null 表示验证通过，返回字符串表示错误信息。
/// 
/// ## 使用示例
/// 
/// ### 必填验证
/// ```dart
/// AppTextField(
///   validator: (value) => AppTextFieldValidators.required(value, '用户名'),
/// )
/// ```
/// 
/// ### 邮箱验证
/// ```dart
/// AppTextField(
///   keyboardType: TextInputType.emailAddress,
///   validator: AppTextFieldValidators.email,
/// )
/// ```
/// 
/// ### 密码验证
/// ```dart
/// AppTextField(
///   obscureText: true,
///   validator: (value) => AppTextFieldValidators.password(value, 6),
/// )
/// ```
/// 
/// ### 手机号验证
/// ```dart
/// AppTextField(
///   keyboardType: TextInputType.phone,
///   validator: AppTextFieldValidators.phone,
/// )
/// ```
/// 
/// ### 组合验证
/// ```dart
/// AppTextField(
///   validator: (value) {
///     // 先验证必填
///     final requiredError = AppTextFieldValidators.required(value, '密码');
///     if (requiredError != null) return requiredError;
///     
///     // 再验证长度
///     return AppTextFieldValidators.password(value, 8);
///   },
/// )
/// ```
/// 
/// ## 相关文件
/// - [Validators]：底层验证工具类
/// - [AppTextField]：通用输入框组件
class AppTextFieldValidators {
  /// 必填验证
  /// 
  /// 验证输入是否为空。
  /// 
  /// [value]：要验证的值
  /// [fieldName]：字段名称，用于生成错误信息（可选）
  /// 
  /// 返回：
  /// - null：验证通过
  /// - 字符串：错误信息
  /// 
  /// 示例：
  /// ```dart
  /// validator: (value) => AppTextFieldValidators.required(value, '用户名'),
  /// // 错误信息：请输入用户名
  /// ```
  static String? required(String? value, [String? fieldName]) {
    return Validators.required(value, fieldName);
  }

  /// 邮箱验证
  /// 
  /// 验证输入是否为有效的邮箱地址。
  /// 
  /// [value]：要验证的值
  /// 
  /// 返回：
  /// - null：验证通过
  /// - 字符串：错误信息
  /// 
  /// 示例：
  /// ```dart
  /// validator: AppTextFieldValidators.email,
  /// // 错误信息：请输入有效的邮箱地址
  /// ```
  static String? email(String? value) {
    return Validators.email(value);
  }

  /// 密码验证
  /// 
  /// 验证密码长度是否符合要求。
  /// 
  /// [value]：要验证的值
  /// [minLength]：最小长度，默认为 6
  /// 
  /// 返回：
  /// - null：验证通过
  /// - 字符串：错误信息
  /// 
  /// 示例：
  /// ```dart
  /// validator: (value) => AppTextFieldValidators.password(value, 8),
  /// // 错误信息：密码长度不能少于8位
  /// ```
  static String? password(String? value, [int minLength = 6]) {
    return Validators.password(value, minLength);
  }

  /// 手机号验证
  /// 
  /// 验证输入是否为有效的中国大陆手机号。
  /// 
  /// [value]：要验证的值
  /// 
  /// 返回：
  /// - null：验证通过
  /// - 字符串：错误信息
  /// 
  /// 示例：
  /// ```dart
  /// validator: AppTextFieldValidators.phone,
  /// // 错误信息：请输入有效的手机号
  /// ```
  static String? phone(String? value) {
    return Validators.phone(value);
  }
}
