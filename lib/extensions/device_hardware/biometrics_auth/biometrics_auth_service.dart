library;

import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:get/get.dart';

enum BiometricType {
  fingerprint,
  face,
  none,
}

class BiometricsAuthService extends GetxService {
  final LocalAuthentication _localAuth = LocalAuthentication();
  
  final RxBool isAvailable = false.obs;
  final RxBool isEnabled = false.obs;
  final Rx<BiometricType> biometricType = BiometricType.none.obs;
  
  @override
  Future<void> onInit() async {
    super.onInit();
    await checkAvailability();
  }
  
  Future<void> checkAvailability() async {
    try {
      final isDeviceSupported = await _localAuth.isDeviceSupported();
      final canCheck = await _localAuth.canCheckBiometrics;
      
      isAvailable.value = isDeviceSupported && canCheck;
      
      if (isAvailable.value) {
        final availableBiometrics = await _localAuth.getAvailableBiometrics();
        
        if (availableBiometrics.contains(BiometricType.fingerprint)) {
          biometricType.value = BiometricType.fingerprint;
        } else if (availableBiometrics.contains(BiometricType.face)) {
          biometricType.value = BiometricType.face;
        } else {
          biometricType.value = BiometricType.none;
        }
      }
    } on PlatformException catch (e) {
      print('[BiometricsAuth] Error checking availability: $e');
      isAvailable.value = false;
    }
  }
  
  Future<bool> authenticate({
    String localizedReason = '请进行身份验证',
    bool useErrorDialogs = true,
    bool stickyAuth = false,
  }) async {
    if (!isAvailable.value) {
      return false;
    }
    
    try {
      final authenticated = await _localAuth.authenticate(
        localizedReason: localizedReason,
        biometricOnly: true,
        sensitiveTransaction: true,
        persistAcrossBackgrounding: stickyAuth,
      );
      
      return authenticated;
    } on PlatformException catch (e) {
      print('[BiometricsAuth] Authentication error: $e');
      return false;
    }
  }
  
  Future<bool> authenticateWithFallback({
    String localizedReason = '请进行身份验证',
    bool useErrorDialogs = true,
    bool stickyAuth = false,
  }) async {
    if (!isAvailable.value) {
      return false;
    }
    
    try {
      final authenticated = await _localAuth.authenticate(
        localizedReason: localizedReason,
        biometricOnly: false,
        sensitiveTransaction: true,
        persistAcrossBackgrounding: stickyAuth,
      );
      
      return authenticated;
    } on PlatformException catch (e) {
      print('[BiometricsAuth] Authentication error: $e');
      return false;
    }
  }
  
  Future<void> stopAuthentication() async {
    try {
      await _localAuth.stopAuthentication();
    } catch (e) {
      print('[BiometricsAuth] Error stopping authentication: $e');
    }
  }
  
  String getBiometricTypeName() {
    switch (biometricType.value) {
      case BiometricType.fingerprint:
        return '指纹';
      case BiometricType.face:
        return '面容';
      default:
        return '生物识别';
    }
  }
}
