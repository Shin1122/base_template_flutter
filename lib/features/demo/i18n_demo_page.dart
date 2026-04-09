// 国际化功能演示页面
// 
// ## 文件说明
// 本文件演示完整的国际化功能，包括语言切换、语言自适应等。
// 
// ## 主要功能
// 1. 显示当前语言信息
// 2. 支持 25 种语言切换
// 3. 语言跟随系统
// 4. 语言持久化
// 5. 实时翻译演示

library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:base_template/core/services/i18n_service.dart';

class I18nDemoPage extends StatelessWidget {
  const I18nDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('多语言切换演示'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCurrentLanguageCard(context),
          const SizedBox(height: 16),
          _buildQuickSwitchCard(context),
          const SizedBox(height: 16),
          _buildAllLanguagesCard(context),
          const SizedBox(height: 16),
          _buildTranslationDemoCard(context),
          const SizedBox(height: 16),
          _buildSystemLanguageCard(context),
        ],
      ),
    );
  }

  Widget _buildCurrentLanguageCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '当前语言',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Obx(() {
            final currentLocale = I18nService.to.currentLocale.value;
            return Row(
              children: [
                const Icon(Icons.language),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        I18nService.to.currentLanguageName,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${currentLocale.languageCode}_${currentLocale.countryCode ?? ''}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildQuickSwitchCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '快速切换',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildQuickButton(context, '中文', const Locale('zh', 'CN')),
              _buildQuickButton(context, 'English', const Locale('en', 'US')),
              _buildQuickButton(context, '日本語', const Locale('ja', 'JP')),
              _buildQuickButton(context, '한국어', const Locale('ko', 'KR')),
              _buildQuickButton(context, 'Français', const Locale('fr', 'FR')),
              _buildQuickButton(context, 'Deutsch', const Locale('de', 'DE')),
              _buildQuickButton(context, 'Español', const Locale('es', 'ES')),
              _buildQuickButton(context, 'Русский', const Locale('ru', 'RU')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickButton(BuildContext context, String label, Locale locale) {
    return Obx(() {
      final isCurrent = I18nService.to.currentLocale.value == locale;
      return ElevatedButton(
        onPressed: () {
          I18nService.to.setLocale(locale);
          showToast('当前语言：$label', context: context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isCurrent ? Theme.of(context).primaryColor : null,
          foregroundColor: isCurrent ? Colors.white : null,
        ),
        child: Text(label),
      );
    });
  }

  Widget _buildAllLanguagesCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '所有支持的语言',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Obx(() {
            final languages = I18nService.to.supportedLanguages;
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: languages.length,
              separatorBuilder: (context, index) => Divider(
                color: Theme.of(context).dividerColor,
                height: 1,
              ),
              itemBuilder: (context, index) {
                final language = languages[index];
                final locale = Locale(
                  language['locale']!.split('_')[0],
                  language['locale']!.split('_').length > 1
                      ? language['locale']!.split('_')[1]
                      : null,
                );
                final isCurrent = I18nService.to.currentLocale.value == locale;
                
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    isCurrent ? Icons.check_circle : Icons.language,
                    color: isCurrent ? Theme.of(context).primaryColor : null,
                  ),
                  title: Text(
                    language['name']!,
                    style: TextStyle(
                      fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
                      color: isCurrent ? Theme.of(context).primaryColor : null,
                    ),
                  ),
                  subtitle: Text(language['code']!),
                  trailing: isCurrent
                      ? Icon(
                          Icons.radio_button_checked,
                          color: Theme.of(context).primaryColor,
                        )
                      : null,
                  onTap: () {
                    I18nService.to.setLocale(locale);
                    showToast(
                      '当前语言：${language['name']}',
                      context: context,
                    );
                  },
                );
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTranslationDemoCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '翻译演示',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          _buildTranslationItem(context, 'common_loading', '加载中...'),
          _buildTranslationItem(context, 'common_success', '操作成功'),
          _buildTranslationItem(context, 'common_failed', '操作失败'),
          _buildTranslationItem(context, 'common_confirm', '确定'),
          _buildTranslationItem(context, 'common_cancel', '取消'),
          _buildTranslationItem(context, 'login_title', '登录'),
          _buildTranslationItem(context, 'home_tab_home', '首页'),
          _buildTranslationItem(context, 'settings_language', '语言设置'),
        ],
      ),
    );
  }

  Widget _buildTranslationItem(BuildContext context, String key, String defaultText) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              key,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontFamily: 'monospace',
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              key.tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemLanguageCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '系统语言',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Obx(() {
            final systemLocale = I18nService.to.systemLocale;
            return Row(
              children: [
                const Icon(Icons.phone_android),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        I18nService.to.getLanguageName(systemLocale),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '系统语言：${systemLocale.languageCode}_${systemLocale.countryCode ?? ''}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    I18nService.to.followSystem();
                    showToast('语言已切换为系统语言', context: context);
                  },
                  icon: const Icon(Icons.sync),
                  label: const Text('跟随系统'),
                ),
              ],
            );
          }),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).primaryColor.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '语言设置会自动保存到本地，下次启动应用时会记住您的选择',
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
