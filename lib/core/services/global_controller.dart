library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GlobalController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxString loadingText = '加载中...'.obs;
  final RxString errorMessage = ''.obs;
  final RxBool hasError = false.obs;
  
  static GlobalController get to => Get.find();
  
  void showLoading([String text = '加载中...']) {
    loadingText.value = text;
    isLoading.value = true;
  }
  
  void hideLoading() {
    isLoading.value = false;
  }
  
  void setError(String error) {
    errorMessage.value = error;
    hasError.value = true;
  }
  
  void clearError() {
    errorMessage.value = '';
    hasError.value = false;
  }
  
  Future<T> withLoading<T>(
    Future<T> Function() action, {
    String loadingText = '加载中...',
    String? errorText,
    bool showError = true,
  }) async {
    try {
      showLoading(loadingText);
      final result = await action();
      hideLoading();
      return result;
    } catch (e) {
      hideLoading();
      if (showError) {
        final error = errorText ?? '操作失败: $e';
        setError(error);
        Get.snackbar(
          '错误',
          error,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
      rethrow;
    }
  }
  
  Future<T?> withErrorHandling<T>(
    Future<T> Function() action, {
    String? errorText,
    bool showError = true,
    T? defaultValue,
  }) async {
    try {
      return await action();
    } catch (e) {
      if (showError) {
        final error = errorText ?? '操作失败: $e';
        Get.snackbar(
          '错误',
          error,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
      return defaultValue;
    }
  }
}
