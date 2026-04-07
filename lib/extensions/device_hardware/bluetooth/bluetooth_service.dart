library;

import 'package:flutter_blue_plus/flutter_blue_plus.dart' as flutter_blue;
import 'package:get/get.dart';

class BluetoothDeviceModel {
  final flutter_blue.BluetoothDevice device;
  final int rssi;
  final String name;
  final String id;
  
  BluetoothDeviceModel({
    required this.device,
    required this.rssi,
    required this.name,
    required this.id,
  });
}

class BluetoothService extends GetxService {
  final RxBool isAvailable = false.obs;
  final RxBool isOn = false.obs;
  final RxBool isScanning = false.obs;
  final RxList<BluetoothDeviceModel> discoveredDevices = <BluetoothDeviceModel>[].obs;
  final RxList<flutter_blue.BluetoothDevice> connectedDevices = <flutter_blue.BluetoothDevice>[].obs;
  
  @override
  Future<void> onInit() async {
    super.onInit();
    await checkAvailability();
  }
  
  Future<void> checkAvailability() async {
    try {
      isAvailable.value = await flutter_blue.FlutterBluePlus.adapterState.first == flutter_blue.BluetoothAdapterState.on;
      isOn.value = isAvailable.value;
    } catch (e) {
      print('[Bluetooth] Error checking availability: $e');
      isAvailable.value = false;
    }
  }
  
  Future<void> startScan({Duration timeout = const Duration(seconds: 10)}) async {
    if (isScanning.value) return;
    
    discoveredDevices.clear();
    isScanning.value = true;
    
    try {
      await flutter_blue.FlutterBluePlus.startScan(timeout: timeout);
      
      flutter_blue.FlutterBluePlus.scanResults.listen((results) {
        for (final result in results) {
          final existingIndex = discoveredDevices.indexWhere(
            (d) => d.id == result.device.remoteId.str,
          );
          
          if (existingIndex >= 0) {
            discoveredDevices[existingIndex] = BluetoothDeviceModel(
              device: result.device,
              rssi: result.rssi,
              name: result.device.platformName,
              id: result.device.remoteId.str,
            );
          } else {
            discoveredDevices.add(BluetoothDeviceModel(
              device: result.device,
              rssi: result.rssi,
              name: result.device.platformName,
              id: result.device.remoteId.str,
            ));
          }
        }
      });
    } catch (e) {
      print('[Bluetooth] Error starting scan: $e');
    } finally {
      isScanning.value = false;
    }
  }
  
  Future<void> stopScan() async {
    try {
      await flutter_blue.FlutterBluePlus.stopScan();
      isScanning.value = false;
    } catch (e) {
      print('[Bluetooth] Error stopping scan: $e');
    }
  }
  
  Future<bool> connect(flutter_blue.BluetoothDevice device, {Duration timeout = const Duration(seconds: 10)}) async {
    try {
      await device.connect(
        license: flutter_blue.License.free,
        timeout: timeout,
      );
      connectedDevices.add(device);
      print('[Bluetooth] Connected to ${device.platformName}');
      return true;
    } catch (e) {
      print('[Bluetooth] Error connecting to device: $e');
      return false;
    }
  }
  
  Future<void> disconnect(flutter_blue.BluetoothDevice device) async {
    try {
      await device.disconnect();
      connectedDevices.remove(device);
      print('[Bluetooth] Disconnected from ${device.platformName}');
    } catch (e) {
      print('[Bluetooth] Error disconnecting from device: $e');
    }
  }
  
  Future<List<flutter_blue.BluetoothService>> discoverServices(flutter_blue.BluetoothDevice device) async {
    try {
      return await device.discoverServices();
    } catch (e) {
      print('[Bluetooth] Error discovering services: $e');
      return [];
    }
  }
  
  Future<void> writeCharacteristic(
    flutter_blue.BluetoothCharacteristic characteristic,
    List<int> value,
  ) async {
    try {
      await characteristic.write(value);
    } catch (e) {
      print('[Bluetooth] Error writing to characteristic: $e');
    }
  }
  
  Future<List<int>> readCharacteristic(
    flutter_blue.BluetoothCharacteristic characteristic,
  ) async {
    try {
      return await characteristic.read();
    } catch (e) {
      print('[Bluetooth] Error reading from characteristic: $e');
      return [];
    }
  }
  
  @override
  void onClose() {
    for (final device in connectedDevices) {
      device.disconnect();
    }
    super.onClose();
  }
}
