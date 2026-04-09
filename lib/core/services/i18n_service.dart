// 国际化服务 - 全球多语言支持（25种语言）
// 
// ## 文件说明
// 本文件提供基于 GetX 的国际化解决方案，支持全球 25 种主要语言。
// 覆盖亚洲、欧洲、美洲、中东等主要出海目标市场。
// 
// ## 支持的语言列表
// 
// ### 东亚（5种）
// - zh_CN: 简体中文（中国大陆）
// - zh_TW: 繁體中文（台灣）
// - zh_HK: 繁體中文（香港）
// - ja_JP: 日本語
// - ko_KR: 한국어
// 
// ### 东南亚（6种）
// - en_US: English (国际/菲律宾)
// - vi_VN: Tiếng Việt (越南)
// - id_ID: Bahasa Indonesia (印尼)
// - th_TH: ภาษาไทย (泰国)
// - ms_MY: Bahasa Melayu (马来西亚)
// - fil_PH: Filipino (菲律宾)
// 
// ### 南亚（1种）
// - hi_IN: हिन्दी (印度)
// 
// ### 欧洲（8种）
// - fr_FR: Français (法国)
// - de_DE: Deutsch (德国)
// - es_ES: Español (西班牙)
// - pt_PT: Português (葡萄牙)
// - it_IT: Italiano (意大利)
// - ru_RU: Русский (俄罗斯)
// - pl_PL: Polski (波兰)
// - nl_NL: Nederlands (荷兰)
// 
// ### 美洲（3种）
// - pt_BR: Português (巴西)
// - es_AR: Español (阿根廷)
// - es_MX: Español (墨西哥)
// 
// ### 中东（2种）
// - ar_SA: العربية (沙特/中东)
// - tr_TR: Türkçe (土耳其)
// 
// ## 使用示例
// ```dart
// // 基础用法
// Text('common_loading'.tr())
// 
// // 切换语言
// I18nService.to.setLocale(const Locale('ja', 'JP'));
// 
// // 带参数
// Text('welcome'.tr(args: {'name': '张三'}))
// ```

library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'storage_service.dart';

class I18nService extends GetxService {
  static I18nService get to => Get.find();
  
  final Rx<Locale> currentLocale = const Locale('zh', 'CN').obs;
  
  final RxList<Locale> supportedLocales = <Locale>[
    const Locale('zh', 'CN'),
    const Locale('zh', 'TW'),
    const Locale('zh', 'HK'),
    const Locale('en', 'US'),
    const Locale('ja', 'JP'),
    const Locale('ko', 'KR'),
    const Locale('fr', 'FR'),
    const Locale('de', 'DE'),
    const Locale('es', 'ES'),
    const Locale('pt', 'PT'),
    const Locale('pt', 'BR'),
    const Locale('es', 'AR'),
    const Locale('es', 'MX'),
    const Locale('ru', 'RU'),
    const Locale('vi', 'VN'),
    const Locale('id', 'ID'),
    const Locale('th', 'TH'),
    const Locale('ms', 'MY'),
    const Locale('fil', 'PH'),
    const Locale('hi', 'IN'),
    const Locale('ar', 'SA'),
    const Locale('tr', 'TR'),
    const Locale('it', 'IT'),
    const Locale('pl', 'PL'),
    const Locale('nl', 'NL'),
  ].obs;
  
  void setLocale(Locale locale) {
    if (supportedLocales.any((l) => l.languageCode == locale.languageCode)) {
      currentLocale.value = locale;
      Get.updateLocale(locale);
      
      StorageService.write(
        'app_language',
        '${locale.languageCode}_${locale.countryCode ?? ''}',
      );
    }
  }
  
  String t(String key, {Map<String, String>? args}) {
    String value = key.tr;
    
    if (args != null) {
      args.forEach((k, v) {
        value = value.replaceAll('{$k}', v);
      });
    }
    
    return value;
  }
  
  bool get isChinese => currentLocale.value.languageCode == 'zh';
  bool get isEnglish => currentLocale.value.languageCode == 'en';
  bool get isJapanese => currentLocale.value.languageCode == 'ja';
  bool get isKorean => currentLocale.value.languageCode == 'ko';
  
  String get currentLanguageCode => currentLocale.value.languageCode;
  String get currentCountryCode => currentLocale.value.countryCode ?? '';
  
  Locale get systemLocale {
    final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
    for (final locale in supportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode &&
          (locale.countryCode == deviceLocale.countryCode || locale.countryCode == null)) {
        return locale;
      }
    }
    for (final locale in supportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode) {
        return locale;
      }
    }
    return supportedLocales.first;
  }
  
  void followSystem() {
    setLocale(systemLocale);
  }
  
  String getLanguageName(Locale locale) {
    final names = {
      'zh': '简体中文',
      'en': 'English',
      'ja': '日本語',
      'ko': '한국어',
      'fr': 'Français',
      'de': 'Deutsch',
      'es': 'Español',
      'pt': 'Português',
      'ru': 'Русский',
      'vi': 'Tiếng Việt',
      'id': 'Bahasa Indonesia',
      'th': 'ภาษาไทย',
      'ms': 'Bahasa Melayu',
      'fil': 'Filipino',
      'hi': 'हिन्दी',
      'ar': 'العربية',
      'tr': 'Türkçe',
      'it': 'Italiano',
      'pl': 'Polski',
      'nl': 'Nederlands',
    };
    return names[locale.languageCode] ?? locale.languageCode;
  }
  
  String get currentLanguageName => getLanguageName(currentLocale.value);
  
  List<Map<String, String>> get supportedLanguages {
    return supportedLocales.map((locale) {
      return {
        'code': '${locale.languageCode}_${locale.countryCode ?? ''}',
        'name': getLanguageName(locale),
        'locale': locale.toString(),
      };
    }).toList();
  }
  
  bool isLanguageSupported(String languageCode) {
    return supportedLocales.any((locale) => locale.languageCode == languageCode);
  }
  
  Locale? findBestLocale(Locale deviceLocale) {
    for (final locale in supportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode &&
          (locale.countryCode == deviceLocale.countryCode || locale.countryCode == null)) {
        return locale;
      }
    }
    for (final locale in supportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode) {
        return locale;
      }
    }
    return null;
  }
  
  void setLocaleByCode(String languageCode, [String? countryCode]) {
    final locale = Locale(languageCode, countryCode ?? '');
    setLocale(locale);
  }
  
  void setLocaleByLanguageCode(String languageCode) {
    final supported = supportedLocales.firstWhere(
      (locale) => locale.languageCode == languageCode,
      orElse: () => supportedLocales.first,
    );
    setLocale(supported);
  }
  
  void resetToDefault() {
    setLocale(const Locale('zh', 'CN'));
  }
}
