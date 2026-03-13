import 'dart:developer' as developer;
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Modern analytics and logging service
/// 
/// This service provides comprehensive analytics and logging
/// with event tracking, user behavior analysis, and error reporting
class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  
  factory AnalyticsService() => _instance;
  
  AnalyticsService._internal();

  bool _isInitialized = false;
  bool _analyticsEnabled = true;
  String? _userId;
  Map<String, dynamic> _userProperties = {};
  String? _sessionId;

  /// Initialize the analytics service
  Future<void> initialize({bool enabled = true}) async {
    if (_isInitialized) return;
    
    _analyticsEnabled = enabled;
    _sessionId = _generateSessionId();
    
    if (enabled) {
      await _collectDeviceInfo();
      await _trackAppStart();
    }
    
    _isInitialized = true;
  }

  /// Generate unique session ID
  String _generateSessionId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  /// Collect device information
  Future<void> _collectDeviceInfo() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final deviceInfo = DeviceInfoPlugin();
      
      Map<String, dynamic> deviceData = {};
      
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        deviceData = {
          'platform': 'Android',
          'os_version': androidInfo.version.release,
          'device_model': androidInfo.model,
          'device_brand': androidInfo.brand,
          'app_version': packageInfo.version,
          'build_number': packageInfo.buildNumber,
        };
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        deviceData = {
          'platform': 'iOS',
          'os_version': iosInfo.systemVersion,
          'device_model': iosInfo.model,
          'device_name': iosInfo.name,
          'app_version': packageInfo.version,
          'build_number': packageInfo.buildNumber,
        };
      } else {
        deviceData = {
          'platform': Platform.operatingSystem,
          'app_version': packageInfo.version,
          'build_number': packageInfo.buildNumber,
        };
      }
      
      setUserProperties(deviceData);
    } catch (e) {
      logError('Failed to collect device info', error: e);
    }
  }

  /// Track app start event
  Future<void> _trackAppStart() async {
    await trackEvent('app_start', {
      'session_id': _sessionId,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Set user ID for analytics
  void setUserId(String? userId) {
    _userId = userId;
    if (_analyticsEnabled) {
      logInfo('User ID set: $userId');
    }
  }

  /// Set user properties
  void setUserProperties(Map<String, dynamic> properties) {
    _userProperties.addAll(properties);
    if (_analyticsEnabled) {
      logInfo('User properties updated: $properties');
    }
  }

  /// Track custom event
  Future<void> trackEvent(
    String eventName, {
    Map<String, dynamic>? parameters,
    bool isCritical = false,
  }) async {
    if (!_analyticsEnabled && !isCritical) return;

    final eventData = {
      'event_name': eventName,
      'timestamp': DateTime.now().toIso8601String(),
      'session_id': _sessionId,
      'user_id': _userId,
      'user_properties': _userProperties,
      'parameters': parameters ?? {},
    };

    if (kDebugMode) {
      _logEventToConsole(eventData);
    } else {
      await _sendEventToAnalytics(eventData);
    }
  }

  /// Track screen view
  Future<void> trackScreenView(
    String screenName, {
    String? screenClass,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('screen_view', parameters: {
      'screen_name': screenName,
      'screen_class': screenClass ?? screenName,
      ...?parameters,
    });
  }

  /// Track user interaction
  Future<void> trackUserInteraction(
    String interactionType,
    String target, {
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('user_interaction', parameters: {
      'interaction_type': interactionType,
      'target': target,
      ...?parameters,
    });
  }

  /// Track performance metrics
  Future<void> trackPerformance(
    String metricName,
    double value, {
    String? unit,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('performance_metric', parameters: {
      'metric_name': metricName,
      'value': value,
      'unit': unit ?? 'ms',
      ...?parameters,
    });
  }

  /// Track error
  Future<void> trackError(
    String error, {
    dynamic errorObject,
    StackTrace? stackTrace,
    bool isFatal = false,
  }) async {
    await trackEvent('error', parameters: {
      'error_message': error,
      'error_type': errorObject?.runtimeType.toString(),
      'stack_trace': stackTrace?.toString(),
      'is_fatal': isFatal,
    }, isCritical: true);
  }

  /// Track API call
  Future<void> trackApiCall(
    String endpoint,
    String method, {
    int? statusCode,
    int? responseTime,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('api_call', parameters: {
      'endpoint': endpoint,
      'method': method,
      'status_code': statusCode,
      'response_time_ms': responseTime,
      ...?parameters,
    });
  }

  /// Track user engagement
  Future<void> trackEngagement(
    String engagementType, {
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('user_engagement', parameters: {
      'engagement_type': engagementType,
      ...?parameters,
    });
  }

  /// Track conversion event
  Future<void> trackConversion(
    String conversionType, {
    double? value,
    String? currency,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('conversion', parameters: {
      'conversion_type': conversionType,
      'value': value,
      'currency': currency,
      ...?parameters,
    });
  }

  /// Log info message
  void logInfo(String message, {Map<String, dynamic>? data}) {
    final logData = {
      'level': 'INFO',
      'message': message,
      'timestamp': DateTime.now().toIso8601String(),
      'session_id': _sessionId,
      'user_id': _userId,
      'data': data ?? {},
    };

    if (kDebugMode) {
      developer.log(
        'INFO: $message',
        name: 'Analytics',
        error: data,
      );
    } else {
      _sendLogToServer(logData);
    }
  }

  /// Log warning message
  void logWarning(String message, {Map<String, dynamic>? data}) {
    final logData = {
      'level': 'WARNING',
      'message': message,
      'timestamp': DateTime.now().toIso8601String(),
      'session_id': _sessionId,
      'user_id': _userId,
      'data': data ?? {},
    };

    if (kDebugMode) {
      developer.log(
        'WARNING: $message',
        name: 'Analytics',
        error: data,
      );
    } else {
      _sendLogToServer(logData);
    }
  }

  /// Log error message
  void logError(String message, {dynamic error, StackTrace? stackTrace}) {
    final logData = {
      'level': 'ERROR',
      'message': message,
      'error': error?.toString(),
      'stack_trace': stackTrace?.toString(),
      'timestamp': DateTime.now().toIso8601String(),
      'session_id': _sessionId,
      'user_id': _userId,
    };

    if (kDebugMode) {
      developer.log(
        'ERROR: $message',
        name: 'Analytics',
        error: error,
        stackTrace: stackTrace,
      );
    } else {
      _sendLogToServer(logData);
    }
  }

  /// Log debug message
  void logDebug(String message, {Map<String, dynamic>? data}) {
    if (!kDebugMode) return;

    final logData = {
      'level': 'DEBUG',
      'message': message,
      'timestamp': DateTime.now().toIso8601String(),
      'session_id': _sessionId,
      'user_id': _userId,
      'data': data ?? {},
    };

    developer.log(
      'DEBUG: $message',
      name: 'Analytics',
      error: data,
    );
  }

  /// Log event to console in debug mode
  void _logEventToConsole(Map<String, dynamic> eventData) {
    developer.log(
      'EVENT: ${eventData['event_name']}',
      name: 'Analytics',
      error: eventData,
    );
  }

  /// Send event to analytics service
  Future<void> _sendEventToAnalytics(Map<String, dynamic> eventData) async {
    try {
      // In a real implementation, this would send to a service like
      // Firebase Analytics, Amplitude, Mixpanel, etc.
      // For now, we'll just log it
      developer.log('Analytics event sent: ${eventData['event_name']}');
    } catch (e) {
      logError('Failed to send analytics event', error: e);
    }
  }

  /// Send log to server
  Future<void> _sendLogToServer(Map<String, dynamic> logData) async {
    try {
      // In a real implementation, this would send to a logging service
      // like Loggly, Papertrail, or a custom endpoint
      developer.log('Log sent: ${logData['level']} - ${logData['message']}');
    } catch (e) {
      // Avoid infinite loop of error logging
      developer.log('Failed to send log to server: $e');
    }
  }

  /// Enable/disable analytics
  void setAnalyticsEnabled(bool enabled) {
    _analyticsEnabled = enabled;
    logInfo('Analytics ${enabled ? 'enabled' : 'disabled'}');
  }

  /// Get current session ID
  String? get sessionId => _sessionId;

  /// Get current user ID
  String? get userId => _userId;

  /// Check if analytics is enabled
  bool get isAnalyticsEnabled => _analyticsEnabled;

  /// Check if service is initialized
  bool get isInitialized => _isInitialized;

  /// Flush any pending analytics data
  Future<void> flush() async {
    if (!_analyticsEnabled) return;
    
    try {
      // In a real implementation, this would flush any buffered data
      developer.log('Analytics data flushed');
    } catch (e) {
      logError('Failed to flush analytics data', error: e);
    }
  }

  /// Reset analytics data
  void reset() {
    _sessionId = _generateSessionId();
    _userId = null;
    _userProperties.clear();
    logInfo('Analytics data reset');
  }
}

/// Performance tracking utility
class PerformanceTracker {
  final String _metricName;
  final Stopwatch _stopwatch = Stopwatch();
  final Map<String, dynamic> _parameters;

  PerformanceTracker(this._metricName, [this._parameters = const {}]);

  /// Start tracking
  void start() {
    _stopwatch.start();
  }

  /// Stop tracking and record the metric
  Future<void> stop() async {
    _stopwatch.stop();
    final duration = _stopwatch.elapsedMilliseconds.toDouble();
    
    await AnalyticsService().trackPerformance(
      _metricName,
      duration,
      unit: 'ms',
      parameters: _parameters,
    );
  }

  /// Track execution time of a function
  static Future<T> track<T>(
    String metricName,
    Future<T> Function() function, {
    Map<String, dynamic>? parameters,
  }) async {
    final tracker = PerformanceTracker(metricName, parameters);
    tracker.start();
    
    try {
      final result = await function();
      await tracker.stop();
      return result;
    } catch (e) {
      await tracker.stop();
      rethrow;
    }
  }
}

/// Analytics provider for Riverpod
final analyticsServiceProvider = Provider<AnalyticsService>(
  (ref) => AnalyticsService(),
);

/// Analytics logger widget
class AnalyticsLogger extends ConsumerWidget {
  final Widget child;
  final String? screenName;

  const AnalyticsLogger({
    super.key,
    required this.child,
    this.screenName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analytics = ref.watch(analyticsServiceProvider);

    // Track screen view when widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (screenName != null) {
        analytics.trackScreenView(screenName!);
      }
    });

    return child;
  }
}

/// Analytics wrapper for common interactions
class AnalyticsWrapper extends StatelessWidget {
  final Widget child;
  final String eventName;
  final Map<String, dynamic>? parameters;
  final VoidCallback? onTap;

  const AnalyticsWrapper({
    super.key,
    required this.child,
    required this.eventName,
    this.parameters,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AnalyticsService().trackUserInteraction(
          'tap',
          eventName,
          parameters: parameters,
        );
        onTap?.call();
      },
      child: child,
    );
  }
}
