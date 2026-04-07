library;

import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

enum NetworkStatus {
  online,
  offline,
  unknown,
}

class NetworkService extends GetxService {
  final Connectivity _connectivity = Connectivity();
  final Rx<NetworkStatus> status = NetworkStatus.unknown.obs;
  final RxList<ConnectivityResult> connectionType = [ConnectivityResult.none].obs;
  
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  
  static NetworkService get to => Get.find();
  
  @override
  Future<void> onInit() async {
    super.onInit();
    await _checkInitialConnection();
    _listenConnectionChange();
  }
  
  Future<void> _checkInitialConnection() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _updateStatus(result);
    } catch (e) {
      status.value = NetworkStatus.unknown;
    }
  }
  
  void _listenConnectionChange() {
    _subscription = _connectivity.onConnectivityChanged.listen(_updateStatus);
  }
  
  void _updateStatus(List<ConnectivityResult> result) {
    connectionType.value = result;
    
    if (result.contains(ConnectivityResult.none) || result.isEmpty) {
      status.value = NetworkStatus.offline;
    } else {
      status.value = NetworkStatus.online;
    }
  }
  
  bool get isOnline => status.value == NetworkStatus.online;
  bool get isOffline => status.value == NetworkStatus.offline;
  
  String get connectionTypeString {
    final result = connectionType.value;
    if (result.isEmpty || result.contains(ConnectivityResult.none)) {
      return '无连接';
    }
    if (result.contains(ConnectivityResult.wifi)) {
      return 'WiFi';
    }
    if (result.contains(ConnectivityResult.mobile)) {
      return '移动网络';
    }
    if (result.contains(ConnectivityResult.ethernet)) {
      return '以太网';
    }
    if (result.contains(ConnectivityResult.bluetooth)) {
      return '蓝牙';
    }
    if (result.contains(ConnectivityResult.vpn)) {
      return 'VPN';
    }
    if (result.contains(ConnectivityResult.other)) {
      return '其他';
    }
    return '未知';
  }
  
  Future<bool> checkConnection() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _updateStatus(result);
      return isOnline;
    } catch (e) {
      return false;
    }
  }
  
  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
