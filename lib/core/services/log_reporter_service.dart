library;

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:base_template/core/utils/date_utils.dart' as app_date;

class LogLevel { 
  final int value;
  const LogLevel(this.value);
  static const debug = LogLevel(0);
  static const info = LogLevel(1);
  static const warning = LogLevel(2);
  static const error = LogLevel(3);
  static const fatal = LogLevel(4);
}

class LogEntry {
  final DateTime timestamp;
  final LogLevel level;
  final String message;
  final String? tag;
  final StackTrace? stackTrace;
  final Map<String, dynamic>? extra;
  
  LogEntry({
    required this.timestamp,
    required this.level,
    required this.message,
    this.tag,
    this.stackTrace,
    this.extra,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'timestamp': app_date.DateUtils.formatDateTime(timestamp),
      'level': level.value,
      'message': message,
      'tag': tag,
      'stackTrace': stackTrace?.toString(),
      'extra': extra,
    };
  }
}

class CrashReport {
  final DateTime timestamp;
  final String error;
  final StackTrace stackTrace;
  final String? userId;
  final String? page;
  final Map<String, dynamic>? context;
  
  CrashReport({
    required this.timestamp,
    required this.error,
    required this.stackTrace,
    this.userId,
    this.page,
    this.context,
  });
  
  Map<String, dynamic> toJson() {
    return {
      'timestamp': app_date.DateUtils.formatDateTime(timestamp),
      'error': error,
      'stackTrace': stackTrace.toString(),
      'userId': userId,
      'page': page,
      'context': context,
    };
  }
}

class LogReporterService extends GetxService {
  static LogReporterService get to => Get.find();
  
  final RxList<LogEntry> logs = <LogEntry>[].obs;
  final RxList<CrashReport> crashes = <CrashReport>[].obs;
  final RxBool isReportingEnabled = true.obs;
  final RxInt maxLogCount = 1000.obs;
  final RxString serverUrl = ''.obs;
  final RxString appId = ''.obs;
  RxString? userId;
  
  LogLevel currentLogLevel = LogLevel.debug;
  
  Future<void> init({
    required String serverUrl,
    required String appId,
    LogLevel logLevel = LogLevel.debug,
    bool enableReporting = true,
    int maxLogs = 1000,
  }) async {
    this.serverUrl.value = serverUrl;
    this.appId.value = appId;
    this.currentLogLevel = logLevel;
    this.isReportingEnabled.value = enableReporting;
    this.maxLogCount.value = maxLogs;
    
    // 设置全局错误捕获
    FlutterError.onError = (FlutterErrorDetails details) {
      reportCrash(
        error: details.exception.toString(),
        stackTrace: details.stack,
        context: {
          'library': details.library,
          'context': details.context.toString(),
        },
      );
    };
  }
  
  void setUserId(String? id) {
    if (id != null) {
      userId = id.obs;
    } else {
      userId = null;
    }
  }
  
  void debug(String message, {String? tag, Map<String, dynamic>? extra}) {
    _log(LogLevel.debug, message, tag: tag, extra: extra);
  }
  
  void info(String message, {String? tag, Map<String, dynamic>? extra}) {
    _log(LogLevel.info, message, tag: tag, extra: extra);
  }
  
  void warning(String message, {String? tag, Map<String, dynamic>? extra}) {
    _log(LogLevel.warning, message, tag: tag, extra: extra);
  }
  
  void error(String message, {String? tag, StackTrace? stackTrace, Map<String, dynamic>? extra}) {
    _log(LogLevel.error, message, tag: tag, stackTrace: stackTrace, extra: extra);
  }
  
  void fatal(String message, {String? tag, StackTrace? stackTrace, Map<String, dynamic>? extra}) {
    _log(LogLevel.fatal, message, tag: tag, stackTrace: stackTrace, extra: extra);
  }
  
  void _log(
    LogLevel level,
    String message, {
    String? tag,
    StackTrace? stackTrace,
    Map<String, dynamic>? extra,
  }) {
    if (level.value < currentLogLevel.value) return;
    
    final entry = LogEntry(
      timestamp: DateTime.now(),
      level: level,
      message: message,
      tag: tag,
      stackTrace: stackTrace,
      extra: extra,
    );
    
    logs.insert(0, entry);
    
    if (logs.length > maxLogCount.value) {
      logs.removeRange(maxLogCount.value, logs.length);
    }
    
    if (isReportingEnabled.value && level.value >= LogLevel.error.value) {
      _reportToServer(entry);
    }
  }
  
  void reportCrash({
    required String error,
    required StackTrace? stackTrace,
    String? page,
    Map<String, dynamic>? context,
  }) {
    final crash = CrashReport(
      timestamp: DateTime.now(),
      error: error,
      stackTrace: stackTrace ?? StackTrace.current,
      userId: userId?.value,
      page: page,
      context: context,
    );
    
    crashes.insert(0, crash);
    
    if (crashes.length > 100) {
      crashes.removeRange(100, crashes.length);
    }
    
    _reportCrashToServer(crash);
  }
  
  Future<void> _reportToServer(LogEntry entry) async {
    try {
      // 上报日志到服务器
    } catch (e) {
      // 静默失败，避免递归上报
    }
  }
  
  Future<void> _reportCrashToServer(CrashReport crash) async {
    try {
      // 上报崩溃信息到服务器
    } catch (e) {
      // 静默失败
    }
  }
  
  List<LogEntry> getLogsByLevel(LogLevel level) {
    return logs.where((log) => log.level == level).toList();
  }
  
  List<LogEntry> getLogsByTag(String tag) {
    return logs.where((log) => log.tag == tag).toList();
  }
  
  List<LogEntry> getRecentLogs({int count = 100}) {
    return logs.take(count).toList();
  }
  
  Future<String> exportLogs() async {
    final logData = logs.map((log) => log.toJson()).toList();
    return jsonEncode(logData);
  }
  
  Future<String> exportCrashes() async {
    final crashData = crashes.map((crash) => crash.toJson()).toList();
    return jsonEncode(crashData);
  }
  
  Future<void> clearLogs() async {
    logs.clear();
  }
  
  Future<void> clearCrashes() async {
    crashes.clear();
  }
  
  Future<void> uploadAllPendingReports() async {
    // 上传所有待上报的日志
  }
}
