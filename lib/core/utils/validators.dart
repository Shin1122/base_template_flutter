/// 表单验证工具类
/// 
/// 【文件作用】
/// 提供常用的表单验证方法
/// 包括必填、邮箱、密码、手机号、确认密码等验证
/// 
/// 【设计理念】
/// - 静态方法，无需实例化
/// - 返回String?类型，null表示验证通过
/// - 支持自定义错误消息
/// 
/// 【使用场景】
/// - 登录/注册表单验证
/// - 用户信息修改验证
/// - 任何需要输入验证的场景
/// 
/// 【使用示例】
/// ```dart
/// TextFormField(
///   validator: (value) => Validators.required(value, '用户名'),
/// );
/// 
/// TextFormField(
///   validator: Validators.email,
/// );
/// ```
class Validators {
  /// 私有构造函数，防止实例化
  Validators._();

  /// 必填验证
  /// 
  /// 【参数】
  /// - value: 要验证的值
  /// - fieldName: 字段名称，用于生成错误消息
  /// 
  /// 【返回值】
  /// - null: 验证通过
  /// - String: 错误消息
  /// 
  /// 【验证规则】
  /// - 值不能为null
  /// - 去除空格后不能为空
  /// 
  /// 【示例】
  /// ```dart
  /// // 基本用法
  /// Validators.required(null); // '此字段不能为空'
  /// Validators.required(''); // '此字段不能为空'
  /// Validators.required('hello'); // null
  /// 
  /// // 自定义字段名
  /// Validators.required(null, '用户名'); // '用户名不能为空'
  /// 
  /// // 在TextFormField中使用
  /// TextFormField(
  ///   validator: (value) => Validators.required(value, '用户名'),
  /// );
  /// ```
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? '此字段'}不能为空';
    }
    return null;
  }

  /// 邮箱格式验证
  /// 
  /// 【参数】
  /// - value: 要验证的邮箱地址
  /// 
  /// 【返回值】
  /// - null: 验证通过
  /// - String: 错误消息
  /// 
  /// 【验证规则】
  /// - 不能为空
  /// - 必须符合邮箱格式
  /// 
  /// 【正则表达式说明】
  /// ^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$
  /// - [\w-\.]+: 用户名部分，允许字母、数字、下划线、连字符、点
  /// - @: 必须包含@符号
  /// - ([\w-]+\.)+: 域名部分，允许多级域名
  /// - [\w-]{2,4}: 顶级域名，2-4个字符
  /// 
  /// 【示例】
  /// ```dart
  /// Validators.email('test@example.com'); // null
  /// Validators.email('invalid-email'); // '请输入有效的邮箱地址'
  /// 
  /// // 在TextFormField中使用
  /// TextFormField(
  ///   validator: Validators.email,
  ///   keyboardType: TextInputType.emailAddress,
  /// );
  /// ```
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return '请输入邮箱';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return '请输入有效的邮箱地址';
    }
    return null;
  }

  /// 密码验证
  /// 
  /// 【参数】
  /// - value: 要验证的密码
  /// - minLength: 最小长度，默认为6
  /// 
  /// 【返回值】
  /// - null: 验证通过
  /// - String: 错误消息
  /// 
  /// 【验证规则】
  /// - 不能为空
  /// - 长度必须大于等于最小长度
  /// 
  /// 【示例】
  /// ```dart
  /// // 默认最小长度6位
  /// Validators.password('123456'); // null
  /// Validators.password('123'); // '密码长度至少为6位'
  /// 
  /// // 自定义最小长度
  /// Validators.password('1234567', 8); // '密码长度至少为8位'
  /// 
  /// // 在TextFormField中使用
  /// TextFormField(
  ///   validator: (value) => Validators.password(value, 8),
  ///   obscureText: true,
  /// );
  /// ```
  static String? password(String? value, [int minLength = 6]) {
    if (value == null || value.isEmpty) {
      return '请输入密码';
    }
    if (value.length < minLength) {
      return '密码长度至少为$minLength位';
    }
    return null;
  }

  /// 手机号验证
  /// 
  /// 【参数】
  /// - value: 要验证的手机号
  /// 
  /// 【返回值】
  /// - null: 验证通过
  /// - String: 错误消息
  /// 
  /// 【验证规则】
  /// - 不能为空
  /// - 必须符合手机号格式
  /// 
  /// 【正则表达式说明】
  /// ^\+?[\d\s-]{10,}$
  /// - \+?: 可选的国际区号前缀
  /// - [\d\s-]{10,}: 至少10位数字，允许空格和连字符
  /// 
  /// 【示例】
  /// ```dart
  /// Validators.phone('13800138000'); // null
  /// Validators.phone('123'); // '请输入有效的手机号'
  /// 
  /// // 在TextFormField中使用
  /// TextFormField(
  ///   validator: Validators.phone,
  ///   keyboardType: TextInputType.phone,
  /// );
  /// ```
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return '请输入手机号';
    }
    if (!RegExp(r'^\+?[\d\s-]{10,}$').hasMatch(value)) {
      return '请输入有效的手机号';
    }
    return null;
  }

  /// 确认密码验证
  /// 
  /// 【参数】
  /// - value: 确认密码的值
  /// - password: 原始密码
  /// 
  /// 【返回值】
  /// - null: 验证通过
  /// - String: 错误消息
  /// 
  /// 【验证规则】
  /// - 不能为空
  /// - 必须与原始密码一致
  /// 
  /// 【使用场景】
  /// 注册、修改密码等需要确认密码的场景
  /// 
  /// 【示例】
  /// ```dart
  /// // 在注册表单中使用
  /// String password = '';
  /// 
  /// TextFormField(
  ///   onChanged: (value) => password = value,
  ///   validator: (value) => Validators.password(value),
  /// );
  /// 
  /// TextFormField(
  ///   validator: (value) => Validators.confirmPassword(value, password),
  /// );
  /// ```
  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return '请确认密码';
    }
    if (value != password) {
      return '两次密码输入不一致';
    }
    return null;
  }

  /// 用户名验证
  /// 
  /// 【参数】
  /// - value: 要验证的用户名
  /// - minLength: 最小长度，默认为3
  /// - maxLength: 最大长度，默认为20
  /// 
  /// 【返回值】
  /// - null: 验证通过
  /// - String: 错误消息
  /// 
  /// 【验证规则】
  /// - 不能为空
  /// - 长度在指定范围内
  /// - 只能包含字母、数字、下划线
  /// 
  /// 【示例】
  /// ```dart
  /// Validators.username('john_doe'); // null
  /// Validators.username('ab'); // '用户名长度至少为3位'
  /// Validators.username('john@doe'); // '用户名只能包含字母、数字、下划线'
  /// ```
  static String? username(String? value, [int minLength = 3, int maxLength = 20]) {
    if (value == null || value.isEmpty) {
      return '请输入用户名';
    }
    if (value.length < minLength) {
      return '用户名长度至少为$minLength位';
    }
    if (value.length > maxLength) {
      return '用户名长度不能超过$maxLength位';
    }
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(value)) {
      return '用户名只能包含字母、数字、下划线';
    }
    return null;
  }

  /// URL验证
  /// 
  /// 【参数】
  /// - value: 要验证的URL
  /// 
  /// 【返回值】
  /// - null: 验证通过
  /// - String: 错误消息
  /// 
  /// 【验证规则】
  /// - 不能为空
  /// - 必须以http://或https://开头
  /// 
  /// 【示例】
  /// ```dart
  /// Validators.url('https://example.com'); // null
  /// Validators.url('example.com'); // '请输入有效的URL'
  /// ```
  static String? url(String? value) {
    if (value == null || value.isEmpty) {
      return '请输入URL';
    }
    if (!RegExp(r'^https?:\/\/.+').hasMatch(value)) {
      return '请输入有效的URL';
    }
    return null;
  }

  /// 自定义正则验证
  /// 
  /// 【参数】
  /// - value: 要验证的值
  /// - pattern: 正则表达式
  /// - errorMsg: 验证失败时的错误消息
  /// 
  /// 【返回值】
  /// - null: 验证通过
  /// - String: 错误消息
  /// 
  /// 【使用场景】
  /// 需要自定义验证规则时使用
  /// 
  /// 【示例】
  /// ```dart
  /// // 验证身份证号
  /// Validators.custom(
  ///   value,
  ///   r'^\d{17}[\dXx]$',
  ///   '请输入有效的身份证号',
  /// );
  /// 
  /// // 验证邮政编码
  /// Validators.custom(
  ///   value,
  ///   r'^\d{6}$',
  ///   '请输入有效的邮政编码',
  /// );
  /// ```
  static String? custom(String? value, String pattern, String errorMsg) {
    if (value == null || value.isEmpty) {
      return '请输入内容';
    }
    if (!RegExp(pattern).hasMatch(value)) {
      return errorMsg;
    }
    return null;
  }

  /// 组合验证器
  /// 
  /// 【参数】
  /// - validators: 验证器列表
  /// 
  /// 【返回值】
  /// 返回一个组合验证器函数
  /// 
  /// 【使用场景】
  /// 需要多个验证规则时使用
  /// 
  /// 【示例】
  /// ```dart
  /// // 先验证必填，再验证邮箱格式
  /// TextFormField(
  ///   validator: Validators.compose([
  ///     (value) => Validators.required(value, '邮箱'),
  ///     Validators.email,
  ///   ]),
  /// );
  /// ```
  static String? Function(String?) compose(List<String? Function(String?)> validators) {
    return (String? value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }
}
