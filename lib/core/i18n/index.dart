// 多语言翻译索引文件
// 自动生成，请勿手动修改

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'ar_SA.dart';
import 'de_DE.dart';
import 'en_US.dart';
import 'es_AR.dart';
import 'es_ES.dart';
import 'es_MX.dart';
import 'fil_PH.dart';
import 'fr_FR.dart';
import 'hi_IN.dart';
import 'id_ID.dart';
import 'it_IT.dart';
import 'ja_JP.dart';
import 'ko_KR.dart';
import 'ms_MY.dart';
import 'nl_NL.dart';
import 'pl_PL.dart';
import 'pt_BR.dart';
import 'pt_PT.dart';
import 'ru_RU.dart';
import 'th_TH.dart';
import 'tr_TR.dart';
import 'vi_VN.dart';
import 'zh_CN.dart';
import 'zh_HK.dart';
import 'zh_TW.dart';

class AppTranslations {
  static Map<String, String> getTranslations(String locale) {
    switch (locale) {
      case 'ar_SA':
        return arSATranslations.keys;
      case 'de_DE':
        return deDETranslations.keys;
      case 'en_US':
        return enUSTranslations.keys;
      case 'es_AR':
        return esARTranslations.keys;
      case 'es_ES':
        return esESTranslations.keys;
      case 'es_MX':
        return esMXTranslations.keys;
      case 'fil_PH':
        return filPHTranslations.keys;
      case 'fr_FR':
        return frFRTranslations.keys;
      case 'hi_IN':
        return hiINTranslations.keys;
      case 'id_ID':
        return idIDTranslations.keys;
      case 'it_IT':
        return itITTranslations.keys;
      case 'ja_JP':
        return jaJPTranslations.keys;
      case 'ko_KR':
        return koKRTranslations.keys;
      case 'ms_MY':
        return msMYTranslations.keys;
      case 'nl_NL':
        return nlNLTranslations.keys;
      case 'pl_PL':
        return plPLTranslations.keys;
      case 'pt_BR':
        return ptBRTranslations.keys;
      case 'pt_PT':
        return ptPTTranslations.keys;
      case 'ru_RU':
        return ruRUTranslations.keys;
      case 'th_TH':
        return thTHTranslations.keys;
      case 'tr_TR':
        return trTRTranslations.keys;
      case 'vi_VN':
        return viVNTranslations.keys;
      case 'zh_CN':
        return zhCNTranslations.keys;
      case 'zh_HK':
        return zhHKTranslations.keys;
      case 'zh_TW':
        return zhTWTranslations.keys;
      default:
        return {};
    }
  }
}

class AppTranslationsDelegate extends LocalizationsDelegate<AppTranslations> {
  const AppTranslationsDelegate();

  @override
  bool isSupported(Locale locale) {
    final languageCode = locale.languageCode;
    return [
      'zh',
      'en',
      'ja',
      'ko',
      'fr',
      'de',
      'es',
      'pt',
      'ru',
      'vi',
      'id',
      'th',
      'ms',
      'fil',
      'hi',
      'ar',
      'tr',
      'it',
      'pl',
      'nl',
    ].contains(languageCode);
  }

  @override
  Future<AppTranslations> load(Locale locale) {
    return SynchronousFuture<AppTranslations>(AppTranslations());
  }

  @override
  bool shouldReload(AppTranslationsDelegate old) => false;
}
