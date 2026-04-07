library;

import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';

class FileUtils {
  FileUtils._();
  
  static Future<String> get appDocDir async {
    final dir = await getApplicationDocumentsDirectory();
    return dir.path;
  }
  
  static Future<String> get appCacheDir async {
    final dir = await getTemporaryDirectory();
    return dir.path;
  }
  
  static Future<File> writeFile(String path, String content) async {
    final file = File(path);
    return await file.writeAsString(content);
  }
  
  static Future<File> writeBytes(String path, List<int> bytes) async {
    final file = File(path);
    return await file.writeAsBytes(bytes);
  }
  
  static Future<String> readFile(String path) async {
    final file = File(path);
    return await file.readAsString();
  }
  
  static Future<List<int>> readBytes(String path) async {
    final file = File(path);
    return await file.readAsBytes();
  }
  
  static Future<bool> exists(String path) async {
    final file = File(path);
    return await file.exists();
  }
  
  static Future<void> delete(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }
  
  static Future<void> deleteDir(String path) async {
    final dir = Directory(path);
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
  }
  
  static Future<void> createDir(String path) async {
    final dir = Directory(path);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
  }
  
  static Future<int> fileSize(String path) async {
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
  
  static String getFileExtension(String path) {
    final lastDot = path.lastIndexOf('.');
    if (lastDot == -1) return '';
    return path.substring(lastDot + 1);
  }
  
  static String getFileName(String path) {
    final lastSeparator = path.lastIndexOf(Platform.pathSeparator);
    if (lastSeparator == -1) return path;
    return path.substring(lastSeparator + 1);
  }
  
  static String getFileNameWithoutExtension(String path) {
    final fileName = getFileName(path);
    final lastDot = fileName.lastIndexOf('.');
    if (lastDot == -1) return fileName;
    return fileName.substring(0, lastDot);
  }
  
  static Future<String> fileHash(String path) async {
    final bytes = await readBytes(path);
    return md5.convert(bytes).toString();
  }
  
  static Future<void> copyFile(String source, String destination) async {
    final sourceFile = File(source);
    if (await sourceFile.exists()) {
      await sourceFile.copy(destination);
    }
  }
  
  static Future<void> moveFile(String source, String destination) async {
    await copyFile(source, destination);
    await delete(source);
  }
  
  static Future<List<FileSystemEntity>> listFiles(String path) async {
    final dir = Directory(path);
    if (await dir.exists()) {
      return dir.list().toList();
    }
    return [];
  }
}
