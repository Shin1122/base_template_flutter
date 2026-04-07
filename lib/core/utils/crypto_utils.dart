library;

import 'dart:convert';
import 'package:crypto/crypto.dart';

class CryptoUtils {
  CryptoUtils._();
  
  static String md5Hash(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }
  
  static String sha1Hash(String input) {
    return sha1.convert(utf8.encode(input)).toString();
  }
  
  static String sha256Hash(String input) {
    return sha256.convert(utf8.encode(input)).toString();
  }
  
  static String base64Encode(String input) {
    return base64.encode(utf8.encode(input));
  }
  
  static String base64Decode(String input) {
    return utf8.decode(base64.decode(input));
  }
  
  static String base64EncodeBytes(List<int> bytes) {
    return base64.encode(bytes);
  }
  
  static List<int> base64DecodeToBytes(String input) {
    return base64.decode(input);
  }
  
  static String simpleEncrypt(String input, String key) {
    final keyBytes = utf8.encode(key);
    final inputBytes = utf8.encode(input);
    final outputBytes = <int>[];
    
    for (var i = 0; i < inputBytes.length; i++) {
      outputBytes.add(inputBytes[i] ^ keyBytes[i % keyBytes.length]);
    }
    
    return base64EncodeBytes(outputBytes);
  }
  
  static String simpleDecrypt(String input, String key) {
    final keyBytes = utf8.encode(key);
    final inputBytes = base64DecodeToBytes(input);
    final outputBytes = <int>[];
    
    for (var i = 0; i < inputBytes.length; i++) {
      outputBytes.add(inputBytes[i] ^ keyBytes[i % keyBytes.length]);
    }
    
    return utf8.decode(outputBytes);
  }
  
  static String generateSignature(
    Map<String, dynamic> params,
    String secret, {
    String algorithm = 'md5',
  }) {
    final sortedKeys = params.keys.toList()..sort();
    final buffer = StringBuffer();
    
    for (final key in sortedKeys) {
      final value = params[key];
      if (value != null && value.toString().isNotEmpty) {
        buffer.write('$key=$value&');
      }
    }
    
    buffer.write('key=$secret');
    
    switch (algorithm) {
      case 'md5':
        return md5Hash(buffer.toString()).toUpperCase();
      case 'sha1':
        return sha1Hash(buffer.toString()).toUpperCase();
      case 'sha256':
        return sha256Hash(buffer.toString()).toUpperCase();
      default:
        return md5Hash(buffer.toString()).toUpperCase();
    }
  }
  
  static bool verifySignature(
    Map<String, dynamic> params,
    String secret,
    String signature, {
    String algorithm = 'md5',
  }) {
    final expectedSignature = generateSignature(params, secret, algorithm: algorithm);
    return expectedSignature == signature.toUpperCase();
  }
}
