import 'dart:developer' as developer;
import 'dart:io';
import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

/// Advanced logging utility
/// 
/// This provides comprehensive logging with multiple levels,
/// file logging, console logging, and structured logging

enum LogLevel {
  debug,
  info,
  warning,
  error,
  fatal,
}

class Logger {
  static final Logger _instance = Logger._internal();
  
  factory Logger() => _instance;
  
  Logger._internal() {
    _initialize();
  }

  bool _isInitialized = false;
  LogLevel _minLevel = kDebugMode ? LogLevel.debug : LogLevel.info;
  bool _enableFileLogging = true;
  bool _enableConsoleLogging = true;
  bool _enableStructuredLogging = true;
  String? _logFilePath;
  final List<LogEntry> _logBuffer = [];
  final int _maxBufferSize = 1000;
  Timer? _flushTimer;
  final Duration _flushInterval = const Duration(seconds: 30);

  /// Initialize logger
  Future<void> _initialize() async {
    if (_isInitialized) return;

    if (_enableFileLogging) {
      await _setupFileLogging();
    }

    if (_enableConsoleLogging) {
      _setupConsoleLogging();
    }

    _setupFlushTimer();
    _isInitialized = true;

    await log('Logger initialized', level: LogLevel.debug);
  }

  /// Setup file logging
  Future<void> _setupFileLogging() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final logsDir = Directory('${directory.path}/logs');
      
      if (!await logsDir.exists()) {
        await logsDir.create(recursive: true);
      }

      final now = DateTime.now();
      final fileName = 'app_log_${now.year}_${now.month}_${now.day}.log';
      _logFilePath = '${logsDir.path}/$fileName';

      // Create or append to log file
      final file = File(_logFilePath!);
      if (!await file.exists()) {
        await file.create();
        await file.writeAsString('=== Log started at ${now.toIso8601String()} ===\n');
      }
    } catch (e) {
      developer.log('Failed to setup file logging: $e');
      _enableFileLogging = false;
    }
  }

  /// Setup console logging
  void _setupConsoleLogging() {
    // Console logging is handled by dart:developer
  }

  /// Setup flush timer
  void _setupFlushTimer() {
    _flushTimer = Timer.periodic(_flushInterval, (_) {
      _flushLogs();
    });
  }

  /// Log a message
  Future<void> log(
    String message, {
    LogLevel level = LogLevel.info,
    String? tag,
    Map<String, dynamic>? extra,
    StackTrace? stackTrace,
    Object? error,
  }) async {
    if (!_shouldLog(level)) return;

    final entry = LogEntry(
      timestamp: DateTime.now(),
      level: level,
      message: message,
      tag: tag ?? 'App',
      extra: extra ?? {},
      stackTrace: stackTrace,
      error: error,
    );

    _logBuffer.add(entry);

    // Trim buffer if too large
    if (_logBuffer.length > _maxBufferSize) {
      _logBuffer.removeRange(0, _logBuffer.length - _maxBufferSize);
    }

    // Log immediately for high priority levels
    if (level == LogLevel.error || level == LogLevel.fatal) {
      await _flushLogs();
    }

    // Console logging
    if (_enableConsoleLogging) {
      _logToConsole(entry);
    }
  }

  /// Check if should log at this level
  bool _shouldLog(LogLevel level) {
    return level.index >= _minLevel.index;
  }

  /// Log to console
  void _logToConsole(LogEntry entry) {
    final levelString = entry.level.name.toUpperCase();
    final timestamp = entry.timestamp.toIso8601String();
    final tag = entry.tag;
    final message = entry.message;

    String logMessage = '[$timestamp] [$levelString] [$tag] $message';

    if (entry.error != null) {
      logMessage += '\nError: ${entry.error}';
    }

    if (entry.stackTrace != null) {
      logMessage += '\nStackTrace: ${entry.stackTrace}';
    }

    if (entry.extra.isNotEmpty) {
      logMessage += '\nExtra: ${entry.extra}';
    }

    switch (entry.level) {
      case LogLevel.debug:
        developer.log(logMessage, level: 300);
        break;
      case LogLevel.info:
        developer.log(logMessage, level: 800);
        break;
      case LogLevel.warning:
        developer.log(logMessage, level: 900);
        break;
      case LogLevel.error:
        developer.log(logMessage, level: 1000, error: entry.error);
        break;
      case LogLevel.fatal:
        developer.log(logMessage, level: 1200, error: entry.error);
        break;
    }
  }

  /// Flush logs to file
  Future<void> _flushLogs() async {
    if (!_enableFileLogging || _logFilePath == null || _logBuffer.isEmpty) {
      return;
    }

    try {
      final file = File(_logFilePath!);
      final sink = file.openWrite(mode: FileMode.append);

      for (final entry in _logBuffer) {
        await sink.write(_formatLogEntry(entry));
      }

      await sink.close();
      _logBuffer.clear();
    } catch (e) {
      developer.log('Failed to flush logs: $e');
    }
  }

  /// Format log entry for file
  String _formatLogEntry(LogEntry entry) {
    final timestamp = entry.timestamp.toIso8601String();
    final level = entry.level.name.toUpperCase();
    final tag = entry.tag;
    final message = entry.message;

    String logLine = '[$timestamp] [$level] [$tag] $message';

    if (entry.error != null) {
      logLine += '\nError: ${entry.error}';
    }

    if (entry.stackTrace != null) {
      logLine += '\nStackTrace: ${entry.stackTrace}';
    }

    if (entry.extra.isNotEmpty) {
      logLine += '\nExtra: ${entry.extra}';
    }

    return '$logLine\n';
  }

  /// Debug level logging
  Future<void> debug(String message, {String? tag, Map<String, dynamic>? extra}) async {
    await log(message, level: LogLevel.debug, tag: tag, extra: extra);
  }

  /// Info level logging
  Future<void> info(String message, {String? tag, Map<String, dynamic>? extra}) async {
    await log(message, level: LogLevel.info, tag: tag, extra: extra);
  }

  /// Warning level logging
  Future<void> warning(String message, {String? tag, Map<String, dynamic>? extra}) async {
    await log(message, level: LogLevel.warning, tag: tag, extra: extra);
  }

  /// Error level logging
  Future<void> error(String message, {String? tag, Map<String, dynamic>? extra, Object? error, StackTrace? stackTrace}) async {
    await log(
      message,
      level: LogLevel.error,
      tag: tag,
      extra: extra,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Fatal level logging
  Future<void> fatal(String message, {String? tag, Map<String, dynamic>? extra, Object? error, StackTrace? stackTrace}) async {
    await log(
      message,
      level: LogLevel.fatal,
      tag: tag,
      extra: extra,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Log network request
  Future<void> logNetworkRequest({
    required String method,
    required String url,
    required int statusCode,
    required Duration duration,
    Map<String, dynamic>? requestData,
    Map<String, dynamic>? responseData,
    dynamic error,
  }) async {
    final level = _getLogLevelFromStatusCode(statusCode);
    final message = 'Network Request: $method $url - $statusCode (${duration.inMilliseconds}ms)';
    
    await log(
      message,
      level: level,
      tag: 'Network',
      extra: {
        'method': method,
        'url': url,
        'status_code': statusCode,
        'duration_ms': duration.inMilliseconds,
        'request_data': requestData,
        'response_data': responseData,
        'error': error?.toString(),
      },
    );
  }

  /// Log user action
  Future<void> logUserAction(String action, {Map<String, dynamic>? data}) async {
    await log(
      'User Action: $action',
      level: LogLevel.info,
      tag: 'User',
      extra: data,
    );
  }

  /// Log performance metric
  Future<void> logPerformance(String operation, Duration duration, {Map<String, dynamic>? data}) async {
    await log(
      'Performance: $operation took ${duration.inMilliseconds}ms',
      level: LogLevel.debug,
      tag: 'Performance',
      extra: {
        'operation': operation,
        'duration_ms': duration.inMilliseconds,
        ...?data,
      },
    );
  }

  /// Log app lifecycle event
  Future<void> logAppLifecycle(String event, {Map<String, dynamic>? data}) async {
    await log(
      'App Lifecycle: $event',
      level: LogLevel.info,
      tag: 'Lifecycle',
      extra: data,
    );
  }

  /// Log API response
  Future<void> logApiResponse(String endpoint, dynamic response, {Map<String, dynamic>? data}) async {
    await log(
      'API Response: $endpoint',
      level: LogLevel.debug,
      tag: 'API',
      extra: {
        'endpoint': endpoint,
        'response': response.toString(),
        ...?data,
      },
    );
  }

  /// Log error with stack trace
  Future<void> logError(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? data,
  }) async {
    await log(
      message,
      level: LogLevel.error,
      tag: 'Error',
      error: error,
      stackTrace: stackTrace,
      extra: data,
    );
  }

  /// Log exception
  Future<void> logException(
    String message,
    Exception exception, {
    StackTrace? stackTrace,
    Map<String, dynamic>? data,
  }) async {
    await log(
      message,
      level: LogLevel.error,
      tag: 'Exception',
      error: exception,
      stackTrace: stackTrace,
      extra: {
        'exception_type': exception.runtimeType.toString(),
        ...?data,
      },
    );
  }

  /// Get log level from status code
  LogLevel _getLogLevelFromStatusCode(int statusCode) {
    if (statusCode >= 500) return LogLevel.error;
    if (statusCode >= 400) return LogLevel.warning;
    return LogLevel.info;
  }

  /// Set minimum log level
  void setMinLevel(LogLevel level) {
    _minLevel = level;
  }

  /// Enable/disable file logging
  void setFileLogging(bool enabled) {
    _enableFileLogging = enabled;
  }

  /// Enable/disable console logging
  void setConsoleLogging(bool enabled) {
    _enableConsoleLogging = enabled;
  }

  /// Enable/disable structured logging
  void setStructuredLogging(bool enabled) {
    _enableStructuredLogging = enabled;
  }

  /// Get log buffer
  List<LogEntry> getLogBuffer() {
    return List.from(_logBuffer);
  }

  /// Get logs by level
  List<LogEntry> getLogsByLevel(LogLevel level) {
    return _logBuffer.where((entry) => entry.level == level).toList();
  }

  /// Get logs by tag
  List<LogEntry> getLogsByTag(String tag) {
    return _logBuffer.where((entry) => entry.tag == tag).toList();
  /// Get logs by time range
  List<LogEntry> getLogsByTimeRange(DateTime start, DateTime end) {
    return _logBuffer.where((entry) {
      return entry.timestamp.isAfter(start) && entry.timestamp.isBefore(end);
    }).toList();
  }

  /// Clear log buffer
  void clearLogBuffer() {
    _logBuffer.clear();
  }

  /// Flush all logs immediately
  Future<void> flushLogs() async {
    await _flushLogs();
  }

  /// Get log file path
  String? getLogFilePath() {
    return _logFilePath;
  }

  /// Get log file size
  Future<int?> getLogFileSize() async {
    if (_logFilePath == null) return null;
    
    try {
      final file = File(_logFilePath!);
      if (await file.exists()) {
        return await file.length();
      }
    } catch (e) {
      await log('Failed to get log file size: $e', level: LogLevel.error);
    }
    
    return null;
  }

  /// Delete old log files
  Future<void> deleteOldLogFiles({int daysToKeep = 7}) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final logsDir = Directory('${directory.path}/logs');
      
      if (!await logsDir.exists()) return;

      final cutoffDate = DateTime.now().subtract(Duration(days: daysToKeep));
      final files = await logsDir.list().toList();

      for (final file in files) {
        if (file is File && file.path.endsWith('.log')) {
          final stat = await file.stat();
          if (stat.modified.isBefore(cutoffDate)) {
            await file.delete();
            await log('Deleted old log file: ${file.path}', level: LogLevel.debug);
          }
        }
      }
    } catch (e) {
      await log('Failed to delete old log files: $e', level: LogLevel.error);
    }
  }

  /// Export logs to file
  Future<String?> exportLogs({DateTime? startDate, DateTime? endDate}) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final exportFile = File('${directory.path}/logs/export_${DateTime.now().millisecondsSinceEpoch}.log');
      
      final sink = exportFile.openWrite();
      
      // Write header
      await sink.write('=== Log Export at ${DateTime.now().toIso8601String()} ===\n');
      
      // Write logs
      final logs = startDate != null && endDate != null
          ? getLogsByTimeRange(startDate, endDate)
          : _logBuffer;
      
      for (final entry in logs) {
        await sink.write(_formatLogEntry(entry));
      }
      
      await sink.close();
      
      await log('Logs exported to: ${exportFile.path}', level: LogLevel.info);
      return exportFile.path;
    } catch (e) {
      await log('Failed to export logs: $e', level: LogLevel.error);
      return null;
    }
  }

  /// Get log statistics
  Map<String, dynamic> getLogStatistics() {
    final stats = <String, dynamic>{};
    
    // Total logs
    stats['total_logs'] = _logBuffer.length;
    
    // Logs by level
    final levelCounts = <String, int>{};
    for (final level in LogLevel.values) {
      levelCounts[level.name] = getLogsByLevel(level).length;
    }
    stats['logs_by_level'] = levelCounts;
    
    // Logs by tag
    final tagCounts = <String, int>{};
    for (final entry in _logBuffer) {
      tagCounts[entry.tag] = (tagCounts[entry.tag] ?? 0) + 1;
    }
    stats['logs_by_tag'] = tagCounts;
    
    // Time range
    if (_logBuffer.isNotEmpty) {
      final timestamps = _logBuffer.map((e) => e.timestamp).toList();
      timestamps.sort();
      stats['time_range'] = {
        'start': timestamps.first.toIso8601String(),
        'end': timestamps.last.toIso8601String(),
      };
    }
    
    // File info
    stats['file_logging_enabled'] = _enableFileLogging;
    stats['log_file_path'] = _logFilePath;
    
    return stats;
  }

  /// Dispose logger
  Future<void> dispose() async {
    _flushTimer?.cancel();
    await _flushLogs();
    _isInitialized = false;
  }
}

/// Log entry model
class LogEntry {
  final DateTime timestamp;
  final LogLevel level;
  final String message;
  final String tag;
  final Map<String, dynamic> extra;
  final StackTrace? stackTrace;
  final Object? error;

  LogEntry({
    required this.timestamp,
    required this.level,
    required this.message,
    required this.tag,
    required this.extra,
    this.stackTrace,
    this.error,
  });

  Map<String, dynamic> toJson() {
    return {
      'timestamp': timestamp.toIso8601String(),
      'level': level.name,
      'message': message,
      'tag': tag,
      'extra': extra,
      'stack_trace': stackTrace?.toString(),
      'error': error?.toString(),
    };
  }

  @override
  String toString() {
    return '[${timestamp.toIso8601String()}] [${level.name.toUpperCase()}] [$tag] $message';
  }
}

/// Global logger instance
final logger = Logger();

/// Extension methods for easy logging
extension LoggerExtensions on Object {
  /// Log debug message for this object
  Future<void> logDebug(String message, {Map<String, dynamic>? extra}) async {
    await logger.debug(message, tag: runtimeType.toString(), extra: extra);
  }

  /// Log info message for this object
  Future<void> logInfo(String message, {Map<String, dynamic>? extra}) async {
    await logger.info(message, tag: runtimeType.toString(), extra: extra);
  }

  /// Log warning message for this object
  Future<void> logWarning(String message, {Map<String, dynamic>? extra}) async {
    await logger.warning(message, tag: runtimeType.toString(), extra: extra);
  }

  /// Log error message for this object
  Future<void> logError(String message, {Object? error, StackTrace? stackTrace, Map<String, dynamic>? extra}) async {
    await logger.error(
      message,
      tag: runtimeType.toString(),
      error: error,
      stackTrace: stackTrace,
      extra: extra,
    );
  }

  /// Log performance for this object
  Future<void> logPerformance(String operation, Duration duration, {Map<String, dynamic>? extra}) async {
    await logger.logPerformance(operation, duration, data: extra);
  }
}

/// Logger utilities
class LoggerUtils {
  /// Measure execution time of a function
  static Future<T> measureTime<T>(
    String operation,
    Future<T> Function() function, {
    String? tag,
    Map<String, dynamic>? extra,
  }) async {
    final stopwatch = Stopwatch()..start();
    
    try {
      final result = await function();
      stopwatch.stop();
      
      await logger.logPerformance(
        operation,
        stopwatch.elapsed,
        data: {
          'tag': tag,
          'success': true,
          ...?extra,
        },
      );
      
      return result;
    } catch (e, stackTrace) {
      stopwatch.stop();
      
      await logger.logPerformance(
        operation,
        stopwatch.elapsed,
        data: {
          'tag': tag,
          'success': false,
          'error': e.toString(),
          ...?extra,
        },
      );
      
      await logger.error(
        'Error in $operation',
        tag: tag,
        error: e,
        stackTrace: stackTrace,
        extra: extra,
      );
      
      rethrow;
    }
  }

  /// Measure execution time of a synchronous function
  static T measureTimeSync<T>(
    String operation,
    T Function() function, {
    String? tag,
    Map<String, dynamic>? extra,
  }) {
    final stopwatch = Stopwatch()..start();
    
    try {
      final result = function();
      stopwatch.stop();
      
      logger.logPerformance(
        operation,
        stopwatch.elapsed,
        data: {
          'tag': tag,
          'success': true,
          ...?extra,
        },
      );
      
      return result;
    } catch (e, stackTrace) {
      stopwatch.stop();
      
      logger.logPerformance(
        operation,
        stopwatch.elapsed,
        data: {
          'tag': tag,
          'success': false,
          'error': e.toString(),
          ...?extra,
        },
      );
      
      logger.error(
        'Error in $operation',
        tag: tag,
        error: e,
        stackTrace: stackTrace,
        extra: extra,
      );
      
      rethrow;
    }
  }

  /// Log function entry and exit
  static Future<T> logFunction<T>(
    String functionName,
    Future<T> Function() function, {
    String? tag,
    Map<String, dynamic>? extra,
  }) async {
    final effectiveTag = tag ?? 'Function';
    await logger.debug('Entering $functionName', tag: effectiveTag, extra: extra);
    
    try {
      final result = await function();
      await logger.debug('Exiting $functionName', tag: effectiveTag, extra: extra);
      return result;
    } catch (e, stackTrace) {
      await logger.error(
        'Error in $functionName',
        tag: effectiveTag,
        error: e,
        stackTrace: stackTrace,
        extra: extra,
      );
      rethrow;
    }
  }

  /// Log synchronous function entry and exit
  static T logFunctionSync<T>(
    String functionName,
    T Function() function, {
    String? tag,
    Map<String, dynamic>? extra,
  }) {
    final effectiveTag = tag ?? 'Function';
    logger.debug('Entering $functionName', tag: effectiveTag, extra: extra);
    
    try {
      final result = function();
      logger.debug('Exiting $functionName', tag: effectiveTag, extra: extra);
      return result;
    } catch (e, stackTrace) {
      logger.error(
        'Error in $functionName',
        tag: effectiveTag,
        error: e,
        stackTrace: stackTrace,
        extra: extra,
      );
      rethrow;
    }
  }

  /// Create a logging decorator for a function
  static Future<T> Function() createLoggingDecorator<T>(
    String functionName,
    Future<T> Function() function, {
    String? tag,
    Map<String, dynamic>? extra,
  }) {
    return () => logFunction(functionName, function, tag: tag, extra: extra);
  }

  /// Create a logging decorator for a synchronous function
  static T Function() createLoggingDecoratorSync<T>(
    String functionName,
    T Function() function, {
    String? tag,
    Map<String, dynamic>? extra,
  }) {
    return () => logFunctionSync(functionName, function, tag: tag, extra: extra);
  }

  /// Log network request with automatic error handling
  static Future<T> logNetworkRequest<T>(
    String method,
    String url,
    Future<T> Function() requestFunction, {
    Map<String, dynamic>? requestData,
    String? tag,
  }) async {
    final effectiveTag = tag ?? 'Network';
    final stopwatch = Stopwatch()..start();
    
    try {
      final response = await requestFunction();
      stopwatch.stop();
      
      await logger.logNetworkRequest(
        method: method,
        url: url,
        statusCode: 200,
        duration: stopwatch.elapsed,
        requestData: requestData,
        responseData: response is Map ? response : {'response': response.toString()},
      );
      
      return response;
    } catch (e, stackTrace) {
      stopwatch.stop();
      
      await logger.logNetworkRequest(
        method: method,
        url: url,
        statusCode: 0,
        duration: stopwatch.elapsed,
        requestData: requestData,
        error: e,
      );
      
      await logger.error(
        'Network request failed: $method $url',
        tag: effectiveTag,
        error: e,
        stackTrace: stackTrace,
        extra: {
          'method': method,
          'url': url,
          'request_data': requestData,
        },
      );
      
      rethrow;
    }
  }

  /// Log user action with automatic context
  static Future<void> logUserAction(
    String action, {
    Map<String, dynamic>? data,
    String? tag,
  }) async {
    final effectiveTag = tag ?? 'User';
    await logger.logUserAction(action, data: {
      'timestamp': DateTime.now().toIso8601String(),
      ...?data,
    });
  }

  /// Log performance metrics
  static Future<void> logPerformanceMetrics(
    Map<String, dynamic> metrics, {
    String? tag,
  }) async {
    final effectiveTag = tag ?? 'Performance';
    
    for (final entry in metrics.entries) {
      if (entry.value is Duration) {
        await logger.logPerformance(
          entry.key,
          entry.value as Duration,
          data: {'tag': effectiveTag},
        );
      } else if (entry.value is num) {
        await logger.info(
          'Metric ${entry.key}: ${entry.value}',
          tag: effectiveTag,
          extra: {
            'metric_name': entry.key,
            'metric_value': entry.value,
            'metric_type': entry.value.runtimeType.toString(),
          },
        );
      }
    }
  }

  /// Log memory usage
  static Future<void> logMemoryUsage({String? tag}) async {
    final effectiveTag = tag ?? 'Memory';
    
    // This would use platform-specific memory APIs
    // For now, we'll log placeholder data
    await logger.info(
      'Memory usage logged',
      tag: effectiveTag,
      extra: {
        'memory_usage_mb': 'placeholder',
        'heap_usage_mb': 'placeholder',
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Log app lifecycle events
  static Future<void> logAppLifecycleEvent(String event, {Map<String, dynamic>? data}) async {
    await logger.logAppLifecycle(event, data: {
      'timestamp': DateTime.now().toIso8601String(),
      ...?data,
    });
  }

  /// Create a context logger for a specific component
  static ContextLogger createContextLogger(String context) {
    return ContextLogger(context);
  }
}

/// Context-specific logger
class ContextLogger {
  final String context;
  final Map<String, dynamic> _defaultExtra;

  ContextLogger(this.context, {Map<String, dynamic>? defaultExtra})
      : _defaultExtra = defaultExtra ?? {};

  /// Log debug message
  Future<void> debug(String message, {Map<String, dynamic>? extra}) async {
    await logger.debug(
      message,
      tag: context,
      extra: {..._defaultExtra, ...?extra},
    );
  }

  /// Log info message
  Future<void> info(String message, {Map<String, dynamic>? extra}) async {
    await logger.info(
      message,
      tag: context,
      extra: {..._defaultExtra, ...?extra},
    );
  }

  /// Log warning message
  Future<void> warning(String message, {Map<String, dynamic>? extra}) async {
    await logger.warning(
      message,
      tag: context,
      extra: {..._defaultExtra, ...?extra},
    );
  }

  /// Log error message
  Future<void> error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? extra,
  }) async {
    await logger.error(
      message,
      tag: context,
      error: error,
      stackTrace: stackTrace,
      extra: {..._defaultExtra, ...?extra},
    );
  }

  /// Log fatal message
  Future<void> fatal(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? extra,
  }) async {
    await logger.fatal(
      message,
      tag: context,
      error: error,
      stackTrace: stackTrace,
      extra: {..._defaultExtra, ...?extra},
    );
  }

  /// Update default extra data
  void updateDefaultExtra(Map<String, dynamic> extra) {
    _defaultExtra.addAll(extra);
  }

  /// Set default extra data
  void setDefaultExtra(Map<String, dynamic> extra) {
    _defaultExtra.clear();
    _defaultExtra.addAll(extra);
  }

  /// Clear default extra data
  void clearDefaultExtra() {
    _defaultExtra.clear();
  }
}
