library;

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ScreenAdapter {
  ScreenAdapter._();
  
  static double get statusBarHeight {
    if (Platform.isAndroid) {
      return MediaQuery.of(Get.context!).padding.top;
    } else if (Platform.isIOS) {
      return MediaQuery.of(Get.context!).padding.top;
    }
    return 0;
  }
  
  static double get navigationBarHeight {
    if (Platform.isAndroid) {
      return MediaQuery.of(Get.context!).padding.bottom;
    } else if (Platform.isIOS) {
      final bottomPadding = MediaQuery.of(Get.context!).padding.bottom;
      return bottomPadding > 20 ? bottomPadding : 34;
    }
    return 0;
  }
  
  static double get safeAreaTop => MediaQuery.of(Get.context!).padding.top;
  static double get safeAreaBottom => MediaQuery.of(Get.context!).padding.bottom;
  static double get screenWidth => MediaQuery.of(Get.context!).size.width;
  static double get screenHeight => MediaQuery.of(Get.context!).size.height;
  
  static Widget safeArea({
    required Widget child,
    bool top = true,
    bool bottom = true,
    Color? backgroundColor,
  }) {
    return SafeArea(
      top: top,
      bottom: bottom,
      minimum: EdgeInsets.only(
        top: top ? 0 : 0,
        bottom: bottom ? 0 : 0,
      ),
      child: child,
    );
  }
  
  static void setStatusBarStyle({
    Brightness brightness = Brightness.dark,
    Color? statusBarColor,
    Color? navigationBarColor,
  }) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarBrightness: brightness,
      statusBarIconBrightness: brightness == Brightness.dark 
          ? Brightness.light 
          : Brightness.dark,
      statusBarColor: statusBarColor ?? Colors.transparent,
      systemNavigationBarColor: navigationBarColor ?? Colors.white,
    ));
  }
  
  static void hideStatusBar() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }
  
  static void showStatusBar() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );
  }
  
  static void setFullScreen(bool enable) {
    if (enable) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }
  
  static void setOrientation(DeviceOrientation orientation) {
    SystemChrome.setPreferredOrientations([orientation]);
  }
  
  static void setPortraitOrientation() {
    setOrientation(DeviceOrientation.portraitUp);
  }
  
  static void setLandscapeOrientation() {
    setOrientation(DeviceOrientation.landscapeLeft);
  }
}
