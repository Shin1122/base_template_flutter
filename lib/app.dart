import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'core/constants/routes.dart';
import 'core/theme/theme_data.dart';
import 'core/theme/theme_controller.dart';
import 'core/i18n/index.dart';
import 'features/splash/splash_page.dart';
import 'features/home/home_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ThemeController());

    return GetMaterialApp(
      title: 'Base Template',
      debugShowCheckedModeBanner: false,
      locale: const Locale('zh', 'CN'),
      fallbackLocale: const Locale('zh', 'CN'),
      localizationsDelegates: [
        AppTranslationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('zh', 'CN'),
        Locale('zh', 'TW'),
        Locale('zh', 'HK'),
        Locale('en', 'US'),
        Locale('ja', 'JP'),
        Locale('ko', 'KR'),
        Locale('fr', 'FR'),
        Locale('de', 'DE'),
        Locale('es', 'ES'),
        Locale('pt', 'PT'),
        Locale('pt', 'BR'),
        Locale('es', 'AR'),
        Locale('es', 'MX'),
        Locale('ru', 'RU'),
        Locale('vi', 'VN'),
        Locale('id', 'ID'),
        Locale('th', 'TH'),
        Locale('ms', 'MY'),
        Locale('fil', 'PH'),
        Locale('hi', 'IN'),
        Locale('ar', 'SA'),
        Locale('tr', 'TR'),
        Locale('it', 'IT'),
        Locale('pl', 'PL'),
        Locale('nl', 'NL'),
      ],
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      defaultTransition: Transition.cupertino,
      initialRoute: Routes.splash,
      getPages: [
        GetPage(
          name: Routes.splash,
          page: () => const SplashPage(),
          binding: BindingsBuilder(() {
            Get.put(SplashController());
          }),
        ),
        GetPage(
          name: Routes.home,
          page: () => const HomePage(),
          binding: BindingsBuilder(() {
            Get.put(HomeController());
          }),
        ),
      ],
    );
  }
}
