// 应用常量定义文件
// 
// 【文件作用】
// 定义应用中使用的颜色、字体等静态常量
// 便于统一管理UI相关的固定值
// 
// 【设计理念】
// - 使用静态常量确保全局一致性
// - 集中管理便于主题切换和维护
// - 与Tailwind CSS颜色体系对齐
// 
// 【使用方式】
// ```dart
// Container(color: AppColors.primary);
// Text('Hello', style: TextStyle(fontFamily: AppFonts.primaryFont));
// ```
// 
// 【颜色说明】
// 颜色值采用16进制格式：0xFF + RRGGBB
// - FF: 透明度（FF表示完全不透明）
// - RRGGBB: RGB颜色值
import 'package:flutter/material.dart';

/// 应用颜色常量
/// 
/// 【设计规范】
/// 颜色命名遵循语义化原则
/// 主色调用于重要操作和强调
/// 辅助色用于次要信息和装饰
class AppColors {
  /// 私有构造函数，防止实例化
  AppColors._();

  /// 主色调
  /// 
  /// 用于主要按钮、选中状态、重要信息高亮
  /// 建议值: 品牌主色
  static const Color primary = Color(0xFF2196F3);
  
  /// 次要色调
  /// 
  /// 用于次要按钮、辅助信息
  /// 与主色调形成视觉层次
  static const Color secondary = Color(0xFF03DAC6);
  
  /// 错误/危险色
  /// 
  /// 用于错误提示、删除操作、警告信息
  /// 建议使用红色系
  static const Color error = Color(0xFFB00020);
  
  /// 成功色
  /// 
  /// 用于成功提示、完成状态、正向反馈
  /// 建议使用绿色系
  static const Color success = Color(0xFF4CAF50);
  
  /// 警告色
  /// 
  /// 用于警告提示、注意事项、中等风险操作
  /// 建议使用橙色系
  static const Color warning = Color(0xFFFF9800);
  
  /// 背景色
  /// 
  /// 页面默认背景色
  /// 建议使用浅灰色，减轻视觉疲劳
  static const Color background = Color(0xFFF5F5F5);
  
  /// 表面色
  /// 
  /// 用于卡片、弹窗等浮层组件的背景
  /// 通常比背景色更亮
  static const Color surface = Color(0xFFFFFFFF);
  
  /// 主要文字颜色
  /// 
  /// 用于标题、正文等重要文字
  /// 建议使用深灰色而非纯黑
  static const Color textPrimary = Color(0xFF212121);
  
  /// 次要文字颜色
  /// 
  /// 用于描述、提示、次要信息
  /// 建议使用中灰色
  static const Color textSecondary = Color(0xFF757575);
}

/// Tailwind风格颜色常量
/// 
/// 【设计规范】
/// 参考Tailwind CSS的颜色体系
/// 使用50-900的色阶表示颜色深浅
/// 
/// 【使用场景】
/// 需要更丰富颜色层次时使用
/// 如渐变、悬停状态等
class TailwindColors {
  /// 私有构造函数，防止实例化
  TailwindColors._();

  /// Indigo主色调系列（紫色系）
  /// 用于主要按钮、强调元素
  static const Color indigo500 = Color(0xFF6366F1);
  static const Color indigo600 = Color(0xFF4F46E5);
  static const Color indigo400 = Color(0xFF818CF8);

  /// 灰色系列
  /// 用于文字、边框、背景
  static const Color gray50 = Color(0xFFF9FAFB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);

  /// 绿色系列
  /// 用于成功状态、正向操作
  static const Color green500 = Color(0xFF10B981);
  static const Color green600 = Color(0xFF059669);

  /// 红色系列
  /// 用于错误、删除、危险操作
  static const Color red500 = Color(0xFFEF4444);
  static const Color red600 = Color(0xFFDC2626);

  /// 橙色系列
  /// 用于警告、推荐标签
  static const Color amber500 = Color(0xFFF59E0B);
  static const Color amber600 = Color(0xFFD97706);

  /// 紫色系列
  /// 用于渐变、装饰元素
  static const Color purple500 = Color(0xFF8B5CF6);
  static const Color purple600 = Color(0xFF7C3AED);
}

/// 应用字体常量
/// 
/// 【设计规范】
/// 统一应用内字体使用
/// 支持多字体配置以适应不同场景
class AppFonts {
  /// 私有构造函数，防止实例化
  AppFonts._();

  /// 主要字体
  /// 
  /// 用于正文、标题等大部分文字
  /// 建议使用系统默认字体或自定义字体
  static const String primaryFont = 'Roboto';
  
  /// 次要字体
  /// 
  /// 用于特殊场景，如代码、数字等
  /// 可使用等宽字体
  static const String secondaryFont = 'Roboto';
}

/// 应用间距常量
/// 
/// 【设计规范】
/// 使用4px为基准的间距系统
/// 便于保持界面一致性
class AppSpacing {
  /// 私有构造函数，防止实例化
  AppSpacing._();

  /// 超小间距 4px
  static const double xs = 4.0;
  
  /// 小间距 8px
  static const double sm = 8.0;
  
  /// 中等间距 16px
  static const double md = 16.0;
  
  /// 大间距 24px
  static const double lg = 24.0;
  
  /// 超大间距 32px
  static const double xl = 32.0;
  
  /// 页面水平内边距
  static const double pageHorizontal = 16.0;
  
  /// 页面垂直内边距
  static const double pageVertical = 16.0;
  
  /// 卡片内边距
  static const double cardPadding = 16.0;
  
  /// 列表项间距
  static const double listItemSpacing = 12.0;
}

/// 应用圆角常量
/// 
/// 【设计规范】
/// 统一应用内圆角大小
/// 保持视觉一致性
class AppRadius {
  /// 私有构造函数，防止实例化
  AppRadius._();

  /// 小圆角 4px
  /// 用于按钮、小标签等
  static const double sm = 4.0;
  
  /// 中等圆角 8px
  /// 用于输入框、小卡片等
  static const double md = 8.0;
  
  /// 大圆角 12px
  /// 用于按钮、中等卡片等
  static const double lg = 12.0;
  
  /// 超大圆角 16px
  /// 用于大卡片、弹窗等
  static const double xl = 16.0;
  
  /// 圆形
  /// 用于头像、圆形按钮等
  static const double full = 999.0;
}

/// 应用阴影常量
/// 
/// 【设计规范】
/// 定义不同层级的阴影效果
/// 用于卡片、弹窗等浮层组件
class AppShadows {
  /// 私有构造函数，防止实例化
  AppShadows._();

  /// 小阴影
  /// 用于轻微浮起的元素
  static List<BoxShadow> get sm => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];
  
  /// 中等阴影
  /// 用于卡片、按钮等
  static List<BoxShadow> get md => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.08),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];
  
  /// 大阴影
  /// 用于弹窗、底部抽屉等
  static List<BoxShadow> get lg => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.12),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];
  
  /// 主色调阴影
  /// 用于主要按钮
  static List<BoxShadow> get primary => [
    BoxShadow(
      color: TailwindColors.indigo500.withValues(alpha: 0.3),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];
}
