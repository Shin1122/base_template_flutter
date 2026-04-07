library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PdfViewerPage extends StatelessWidget {
  final String filePath;
  final String? url;
  final String? title;
  
  const PdfViewerPage({
    super.key,
    required this.filePath,
    this.url,
    this.title,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(title ?? 'PDF预览'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // 分享PDF
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'open_with':
                  // 用其他应用打开
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'open_with',
                child: Text('用其他应用打开'),
              ),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.picture_as_pdf,
              size: 80,
              color: Color(0xFFEF4444),
            ),
            const SizedBox(height: 16),
            const Text(
              'PDF预览功能',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              url ?? filePath,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () async {
                // 打开PDF
              },
              icon: const Icon(Icons.open_in_new),
              label: const Text('打开PDF'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6366F1),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PdfService extends GetxService {
  static PdfService get to => Get.find();
  
  Future<void> openPdf({
    required String path,
    String? title,
  }) async {
    Get.to(() => PdfViewerPage(
      filePath: path,
      title: title,
    ));
  }
  
  Future<void> openPdfFromUrl({
    required String url,
    String? title,
  }) async {
    Get.to(() => PdfViewerPage(
      filePath: '',
      url: url,
      title: title,
    ));
  }
  
  Future<bool> savePdfToFiles({
    required String url,
    required String fileName,
  }) async {
    // 保存PDF到文件
    return true;
  }
}
