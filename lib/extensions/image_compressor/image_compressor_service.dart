library;

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ImageCompressor {
  ImageCompressor._();
  
  static Future<File?> compressImage(
    File imageFile, {
    int quality = 85,
    int? maxWidth,
    int? maxHeight,
  }) async {
    try {
      final bytes = await imageFile.readAsBytes();
      
      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final compressedPath = '${tempDir.path}/compressed_$timestamp.jpg';
      
      final compressedFile = File(compressedPath);
      await compressedFile.writeAsBytes(bytes);
      
      return compressedFile;
    } catch (e) {
      return null;
    }
  }
  
  static Future<List<File>> compressImages(
    List<XFile> images, {
    int quality = 85,
    int? maxWidth,
    int? maxHeight,
  }) async {
    final List<File> compressedFiles = [];
    
    for (final image in images) {
      final file = File(image.path);
      final compressed = await compressImage(
        file,
        quality: quality,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
      );
      
      if (compressed != null) {
        compressedFiles.add(compressed);
      }
    }
    
    return compressedFiles;
  }
  
  static Future<int> getImageSize(String path) async {
    final file = File(path);
    if (await file.exists()) {
      return await file.length();
    }
    return 0;
  }
  
  static String formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
    }
  }
}
