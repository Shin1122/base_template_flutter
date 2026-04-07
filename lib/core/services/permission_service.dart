library;

import 'package:permission_handler/permission_handler.dart';
import 'package:get/get.dart';

class PermissionService extends GetxService {
  static PermissionService get to => Get.find();
  
  Future<bool> request(Permission permission) async {
    final status = await permission.request();
    return status.isGranted;
  }
  
  Future<bool> requestMultiple(List<Permission> permissions) async {
    final statuses = await permissions.request();
    return statuses.values.every((status) => status.isGranted);
  }
  
  Future<bool> check(Permission permission) async {
    final status = await permission.status;
    return status.isGranted;
  }
  
  Future<PermissionStatus> getStatus(Permission permission) async {
    return await permission.status;
  }
  
  Future<bool> shouldShowRequestRationale(Permission permission) async {
    return await permission.shouldShowRequestRationale;
  }
  
  Future<bool> openSettings() async {
    return await openAppSettings();
  }
  
  Future<bool> requestCamera() async {
    return await request(Permission.camera);
  }
  
  Future<bool> requestPhotos() async {
    return await request(Permission.photos);
  }
  
  Future<bool> requestStorage() async {
    return await request(Permission.storage);
  }
  
  Future<bool> requestLocation() async {
    return await request(Permission.location);
  }
  
  Future<bool> requestLocationAlways() async {
    return await request(Permission.locationAlways);
  }
  
  Future<bool> requestLocationWhenInUse() async {
    return await request(Permission.locationWhenInUse);
  }
  
  Future<bool> requestMicrophone() async {
    return await request(Permission.microphone);
  }
  
  Future<bool> requestContacts() async {
    return await request(Permission.contacts);
  }
  
  Future<bool> requestPhone() async {
    return await request(Permission.phone);
  }
  
  Future<bool> requestSms() async {
    return await request(Permission.sms);
  }
  
  Future<bool> requestCalendar() async {
    return await request(Permission.calendarFullAccess);
  }
  
  Future<bool> requestBluetooth() async {
    return await request(Permission.bluetooth);
  }
  
  Future<bool> requestBluetoothConnect() async {
    return await request(Permission.bluetoothConnect);
  }
  
  Future<bool> requestBluetoothScan() async {
    return await request(Permission.bluetoothScan);
  }
  
  Future<bool> requestNotification() async {
    return await request(Permission.notification);
  }
  
  Future<bool> requestMediaLibrary() async {
    return await request(Permission.mediaLibrary);
  }
  
  Future<bool> checkCamera() async {
    return await check(Permission.camera);
  }
  
  Future<bool> checkPhotos() async {
    return await check(Permission.photos);
  }
  
  Future<bool> checkStorage() async {
    return await check(Permission.storage);
  }
  
  Future<bool> checkLocation() async {
    return await check(Permission.location);
  }
  
  Future<bool> checkMicrophone() async {
    return await check(Permission.microphone);
  }
}
