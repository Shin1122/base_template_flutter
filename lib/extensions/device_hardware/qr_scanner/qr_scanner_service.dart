library;

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:get/get.dart';

class QrScannerController extends GetxController {
  MobileScannerController? scannerController;
  final RxBool isScanning = false.obs;
  final RxString lastScanned = ''.obs;
  final RxString errorMessage = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    initScanner();
  }
  
  void initScanner() {
    scannerController = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: CameraFacing.back,
      torchEnabled: false,
    );
    isScanning.value = true;
  }
  
  void onDetect(BarcodeCapture capture) {
    final barcodes = capture.barcodes;
    if (barcodes.isNotEmpty) {
      final barcode = barcodes.first;
      if (barcode.rawValue != null) {
        lastScanned.value = barcode.rawValue!;
        stopScanning();
        
        Get.back(result: barcode.rawValue);
      }
    }
  }
  
  void toggleTorch() {
    scannerController?.toggleTorch();
  }
  
  void switchCamera() {
    scannerController?.switchCamera();
  }
  
  void stopScanning() {
    isScanning.value = false;
    scannerController?.stop();
  }
  
  void startScanning() {
    isScanning.value = true;
    scannerController?.start();
  }
  
  @override
  void onClose() {
    scannerController?.dispose();
    super.onClose();
  }
}

class QrScannerService {
  static Future<String?> scanQrCode({
    String? title,
    bool showTorchButton = true,
    bool showCameraSwitch = true,
  }) async {
    final result = await Get.to<String>(
      () => _QrScannerPage(
        title: title,
        showTorchButton: showTorchButton,
        showCameraSwitch: showCameraSwitch,
      ),
    );
    
    return result;
  }
}

class _QrScannerPage extends StatelessWidget {
  final String? title;
  final bool showTorchButton;
  final bool showCameraSwitch;
  
  const _QrScannerPage({
    this.title,
    this.showTorchButton = true,
    this.showCameraSwitch = true,
  });
  
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(QrScannerController());
    
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(title ?? '扫码'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: controller.scannerController,
            onDetect: controller.onDetect,
          ),
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (showTorchButton)
                  IconButton(
                    icon: const Icon(Icons.flash_on, color: Colors.white, size: 32),
                    onPressed: controller.toggleTorch,
                  ),
                if (showCameraSwitch)
                  IconButton(
                    icon: const Icon(Icons.cameraswitch, color: Colors.white, size: 32),
                    onPressed: controller.switchCamera,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
