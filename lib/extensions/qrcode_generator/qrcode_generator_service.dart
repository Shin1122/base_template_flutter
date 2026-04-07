library;

import 'dart:typed_data';
import 'package:flutter/material.dart';

enum QrErrorCorrectionLevel { L, M, Q, H }

class QrCodeData {
  final String data;
  final int size;
  final Color foregroundColor;
  final Color backgroundColor;
  final QrErrorCorrectionLevel errorCorrectionLevel;
  final double borderRadius;
  final bool hasLogo;
  final String? logoPath;
  final double? logoSize;
  
  const QrCodeData({
    required this.data,
    this.size = 200,
    this.foregroundColor = Colors.black,
    this.backgroundColor = Colors.white,
    this.errorCorrectionLevel = QrErrorCorrectionLevel.M,
    this.borderRadius = 8.0,
    this.hasLogo = false,
    this.logoPath,
    this.logoSize,
  });
}

class QrCodeGenerator {
  QrCodeGenerator._();
  
  static Widget generate(QrCodeData data) {
    return Container(
      width: data.size.toDouble(),
      height: data.size.toDouble(),
      decoration: BoxDecoration(
        color: data.backgroundColor,
        borderRadius: BorderRadius.circular(data.borderRadius),
      ),
      child: CustomPaint(
        painter: _QrPainter(data),
      ),
    );
  }
  
  static Future<Uint8List?> generateToBytes(QrCodeData data) async {
    // 生成二维码图片字节
    return null;
  }
  
  static Future<String?> generateToBase64(QrCodeData data) async {
    // 生成二维码Base64
    return null;
  }
}

class _QrPainter extends CustomPainter {
  final QrCodeData data;
  
  _QrPainter(this.data);
  
  @override
  void paint(Canvas canvas, Size size) {
    // 绘制二维码
    final paint = Paint()
      ..color = data.foregroundColor
      ..style = PaintingStyle.fill;
    
    // 简单的占位绘制
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.2, size.height * 0.2, size.width * 0.6, size.height * 0.6),
      paint,
    );
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BarcodeGenerator {
  BarcodeGenerator._();
  
  static Widget generateBarcode({
    required String data,
    required String type,
    double width = 300,
    double height = 100,
    Color color = Colors.black,
    Color backgroundColor = Colors.white,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(
          data,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}
