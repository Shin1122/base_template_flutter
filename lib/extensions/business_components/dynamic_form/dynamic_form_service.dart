library;

enum FormFieldType {
  text,
  number,
  email,
  phone,
  password,
  textarea,
  select,
  date,
  time,
  datetime,
  switch_,
  checkbox,
  radio,
  file,
  image,
}

class FormFieldConfig {
  final String key;
  final String label;
  final FormFieldType type;
  final String? placeholder;
  final String? defaultValue;
  final bool required;
  final bool enabled;
  final int? maxLength;
  final int? maxLines;
  final int? minLength;
  final int? minLines;
  final String? pattern;
  final String? patternMessage;
  final List<Map<String, dynamic>>? options;
  final Map<String, dynamic>? extra;
  final String? Function(dynamic value)? validator;
  
  const FormFieldConfig({
    required this.key,
    required this.label,
    required this.type,
    this.placeholder,
    this.defaultValue,
    this.required = false,
    this.enabled = true,
    this.maxLength,
    this.maxLines,
    this.minLength,
    this.minLines,
    this.pattern,
    this.patternMessage,
    this.options,
    this.extra,
    this.validator,
  });
  
  factory FormFieldConfig.fromJson(Map<String, dynamic> json) {
    return FormFieldConfig(
      key: json['key'] ?? '',
      label: json['label'] ?? '',
      type: FormFieldType.values.firstWhere(
        (e) => e.toString().split('.').last == json['type'],
        orElse: () => FormFieldType.text,
      ),
      placeholder: json['placeholder'],
      defaultValue: json['defaultValue'],
      required: json['required'] ?? false,
      enabled: json['enabled'] ?? true,
      maxLength: json['maxLength'],
      maxLines: json['maxLines'],
      minLength: json['minLength'],
      minLines: json['minLines'],
      pattern: json['pattern'],
      patternMessage: json['patternMessage'],
      options: json['options'] != null
          ? List<Map<String, dynamic>>.from(json['options'])
          : null,
      extra: json['extra'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'label': label,
      'type': type.toString().split('.').last,
      'placeholder': placeholder,
      'defaultValue': defaultValue,
      'required': required,
      'enabled': enabled,
      'maxLength': maxLength,
      'maxLines': maxLines,
      'minLength': minLength,
      'minLines': minLines,
      'pattern': pattern,
      'patternMessage': patternMessage,
      'options': options,
      'extra': extra,
    };
  }
}

class FormConfig {
  final String title;
  final String? description;
  final List<FormFieldConfig> fields;
  final String? submitText;
  final Map<String, dynamic>? extra;
  
  const FormConfig({
    required this.title,
    this.description,
    required this.fields,
    this.submitText,
    this.extra,
  });
  
  factory FormConfig.fromJson(Map<String, dynamic> json) {
    return FormConfig(
      title: json['title'] ?? '',
      description: json['description'],
      fields: json['fields'] != null
          ? (json['fields'] as List)
              .map((f) => FormFieldConfig.fromJson(f))
              .toList()
          : [],
      submitText: json['submitText'],
      extra: json['extra'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'fields': fields.map((f) => f.toJson()).toList(),
      'submitText': submitText,
      'extra': extra,
    };
  }
}

class DynamicFormService {
  static final DynamicFormService _instance = DynamicFormService._internal();
  factory DynamicFormService() => _instance;
  DynamicFormService._internal();
  
  FormConfig parseConfig(Map<String, dynamic> json) {
    return FormConfig.fromJson(json);
  }
  
  Map<String, dynamic> getInitialValues(FormConfig config) {
    final values = <String, dynamic>{};
    for (final field in config.fields) {
      values[field.key] = field.defaultValue;
    }
    return values;
  }
  
  String? validateField(FormFieldConfig config, dynamic value) {
    if (config.required && (value == null || value.toString().isEmpty)) {
      return '${config.label}不能为空';
    }
    
    if (config.minLength != null && value != null && value.toString().length < config.minLength!) {
      return '${config.label}长度不能少于${config.minLength}个字符';
    }
    
    if (config.maxLength != null && value != null && value.toString().length > config.maxLength!) {
      return '${config.label}长度不能超过${config.maxLength}个字符';
    }
    
    if (config.pattern != null && value != null && value.toString().isNotEmpty) {
      final regex = RegExp(config.pattern!);
      if (!regex.hasMatch(value.toString())) {
        return config.patternMessage ?? '${config.label}格式不正确';
      }
    }
    
    if (config.validator != null) {
      return config.validator!(value);
    }
    
    return null;
  }
  
  Map<String, String?> validateForm(FormConfig config, Map<String, dynamic> values) {
    final errors = <String, String?>{};
    for (final field in config.fields) {
      errors[field.key] = validateField(field, values[field.key]);
    }
    return errors;
  }
  
  bool isFormValid(Map<String, String?> errors) {
    return errors.values.every((error) => error == null);
  }
}
