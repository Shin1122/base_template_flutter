library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum AdType {
  banner,
  interstitial,
  rewarded,
  splash,
}

abstract class AdProvider {
  Future<void> init();
  Future<void> loadAd(AdType type, String adId);
  Future<void> showAd(AdType type, String adId);
  Future<void> disposeAd(AdType type, String adId);
}

class PangleAdProvider implements AdProvider {
  @override
  Future<void> init() async {
    print('[Ads] Pangle initialized');
  }
  
  @override
  Future<void> loadAd(AdType type, String adId) async {
    print('[Ads] Loading Pangle ad: $type, $adId');
  }
  
  @override
  Future<void> showAd(AdType type, String adId) async {
    print('[Ads] Showing Pangle ad: $type, $adId');
  }
  
  @override
  Future<void> disposeAd(AdType type, String adId) async {
    print('[Ads] Disposing Pangle ad: $type, $adId');
  }
}

class GDTAdProvider implements AdProvider {
  @override
  Future<void> init() async {
    print('[Ads] GDT initialized');
  }
  
  @override
  Future<void> loadAd(AdType type, String adId) async {
    print('[Ads] Loading GDT ad: $type, $adId');
  }
  
  @override
  Future<void> showAd(AdType type, String adId) async {
    print('[Ads] Showing GDT ad: $type, $adId');
  }
  
  @override
  Future<void> disposeAd(AdType type, String adId) async {
    print('[Ads] Disposing GDT ad: $type, $adId');
  }
}

class AdMobProvider implements AdProvider {
  @override
  Future<void> init() async {
    print('[Ads] AdMob initialized');
  }
  
  @override
  Future<void> loadAd(AdType type, String adId) async {
    print('[Ads] Loading AdMob ad: $type, $adId');
  }
  
  @override
  Future<void> showAd(AdType type, String adId) async {
    print('[Ads] Showing AdMob ad: $type, $adId');
  }
  
  @override
  Future<void> disposeAd(AdType type, String adId) async {
    print('[Ads] Disposing AdMob ad: $type, $adId');
  }
}

class AdsService extends GetxService {
  final Map<AdType, AdProvider> _providers = {};
  
  Future<void> registerProvider(AdType type, AdProvider provider) async {
    await provider.init();
    _providers[type] = provider;
  }
  
  Future<void> loadAd(AdType type, String adId) async {
    final provider = _providers[type];
    if (provider != null) {
      await provider.loadAd(type, adId);
    }
  }
  
  Future<void> showAd(AdType type, String adId) async {
    final provider = _providers[type];
    if (provider != null) {
      await provider.showAd(type, adId);
    }
  }
  
  Future<void> disposeAd(AdType type, String adId) async {
    final provider = _providers[type];
    if (provider != null) {
      await provider.disposeAd(type, adId);
    }
  }
  
  Widget getBannerAd(String adId, {double? width, double? height}) {
    return Container(
      width: width ?? 320,
      height: height ?? 50,
      color: Colors.grey[200],
      child: const Center(
        child: Text('Banner Ad'),
      ),
    );
  }
  
  Future<bool> showRewardedAd(String adId) async {
    await showAd(AdType.rewarded, adId);
    return true;
  }
  
  Future<void> showInterstitialAd(String adId) async {
    await showAd(AdType.interstitial, adId);
  }
}
