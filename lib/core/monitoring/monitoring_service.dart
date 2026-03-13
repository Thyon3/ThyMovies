import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Advanced monitoring and analytics service
/// 
/// This provides comprehensive monitoring with:
/// - User behavior tracking
/// - Performance monitoring
/// - Error tracking
/// - Custom event tracking
/// - Session management
/// - Real-time analytics
/// - Data export capabilities

class MonitoringService {
  static final MonitoringService _instance = MonitoringService._internal();
  
  factory MonitoringService() => _instance;
  
  MonitoringService._internal();

  bool _isInitialized = false;
  String? _userId;
  String? _sessionId;
  DateTime? _sessionStart;
  final List<MonitoringEvent> _events = [];
  final Map<String, dynamic> _userProperties = {};
  final Map<String, dynamic> _sessionProperties = {};
  Timer? _sessionTimer;
  final Map<String, int> _eventCounts = {};
  final Map<String, double> _performanceMetrics = {};

  /// Initialize monitoring service
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await _startNewSession();
      _setupPerformanceMonitoring();
      _isInitialized = true;
      
      developer.log('MonitoringService initialized');
    } catch (e) {
      developer.log('Failed to initialize MonitoringService: $e');
    }
  }

  /// Start new session
  Future<void> _startNewSession() async {
    _sessionId = _generateSessionId();
    _sessionStart = DateTime.now();
    _sessionProperties.clear();
    _eventCounts.clear();
    
    _sessionTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      _updateSessionMetrics();
    });

    await _trackEvent('session_start', {
      'session_id': _sessionId,
      'timestamp': _sessionStart?.toIso8601String(),
    });
  }

  /// Generate session ID
  String _generateSessionId() {
    return '${DateTime.now().millisecondsSinceEpoch}-${_generateRandomString(8)}';
  }

  /// Generate random string
  String _generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = DateTime.now().millisecondsSinceEpoch;
    return String.fromCharCodes(
      Iterable.generate(length, (index) => chars.codeUnitAt((random + index) % chars.length)),
    );
  }

  /// Setup performance monitoring
  void _setupPerformanceMonitoring() {
    // This would integrate with platform-specific performance APIs
    // For now, we'll track basic metrics
  }

  /// Set user ID
  void setUserId(String? userId) {
    _userId = userId;
    if (userId != null) {
      _userProperties['user_id'] = userId;
    }
  }

  /// Set user property
  void setUserProperty(String key, dynamic value) {
    _userProperties[key] = value;
  }

  /// Set session property
  void setSessionProperty(String key, dynamic value) {
    _sessionProperties[key] = value;
  }

  /// Track custom event
  Future<void> trackEvent(String eventName, {
    Map<String, dynamic>? parameters,
    Map<String, dynamic>? userProperties,
    Map<String, dynamic>? sessionProperties,
  }) async {
    final event = MonitoringEvent(
      eventName,
      DateTime.now(),
      parameters: parameters ?? {},
      userProperties: {..._userProperties, ...?userProperties},
      sessionProperties: {..._sessionProperties, ...?sessionProperties},
    );

    _events.add(event);
    _incrementEventCount(eventName);

    if (kDebugMode) {
      developer.log('Event tracked: $eventName', error: parameters);
    }

    // In a real app, this would send to analytics service
    await _sendEventToAnalytics(event);
  }

  /// Increment event count
  void _incrementEventCount(String eventName) {
    _eventCounts[eventName] = (_eventCounts[eventName] ?? 0) + 1;
  }

  /// Track screen view
  Future<void> trackScreenView(String screenName, {
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('screen_view', parameters: {
      'screen_name': screenName,
      ...?parameters,
    });

    setSessionProperty('current_screen', screenName);
  }

  /// Track user interaction
  Future<void> trackUserInteraction(String action, {
    String? target,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('user_interaction', parameters: {
      'action': action,
      'target': target,
      ...?parameters,
    });
  }

  /// Track button click
  Future<void> trackButtonClick(String buttonName, {
    String? screen,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('button_click', parameters: {
      'button_name': buttonName,
      'screen': screen,
      ...?parameters,
    });
  }

  /// Track form submission
  Future<void> trackFormSubmission(String formName, {
    Map<String, dynamic>? formData,
    bool success = true,
    String? error,
  }) async {
    await trackEvent('form_submission', parameters: {
      'form_name': formName,
      'form_data': formData,
      'success': success,
      'error': error,
    });
  }

  /// Track search
  Future<void> trackSearch(String query, {
    int? resultCount,
    String? category,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('search', parameters: {
      'query': query,
      'result_count': resultCount,
      'category': category,
      ...?parameters,
    });
  }

  /// Track error
  Future<void> trackError(String error, {
    String? stackTrace,
    String? context,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('error', parameters: {
      'error_message': error,
      'stack_trace': stackTrace,
      'context': context,
      ...?parameters,
    });
  }

  /// Track performance metric
  Future<void> trackPerformance(String metricName, double value, {
    String? unit,
    Map<String, dynamic>? parameters,
  }) async {
    _performanceMetrics[metricName] = value;

    await trackEvent('performance', parameters: {
      'metric_name': metricName,
      'value': value,
      'unit': unit ?? 'ms',
      ...?parameters,
    });
  }

  /// Track app lifecycle event
  Future<void> trackAppLifecycle(String event, {
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('app_lifecycle', parameters: {
      'event': event,
      ...?parameters,
    });
  }

  /// Track network request
  Future<void> trackNetworkRequest({
    required String method,
    required String url,
    required int statusCode,
    required Duration duration,
    Map<String, dynamic>? requestData,
    Map<String, dynamic>? responseData,
    dynamic error,
  }) async {
    await trackEvent('network_request', parameters: {
      'method': method,
      'url': url,
      'status_code': statusCode,
      'duration_ms': duration.inMilliseconds,
      'request_data': requestData,
      'response_data': responseData,
      'error': error?.toString(),
    });
  }

  /// Track conversion
  Future<void> trackConversion(String conversionType, {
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

  /// Track user engagement
  Future<void> trackEngagement(String engagementType, {
    String? target,
    Map<String, dynamic>? parameters,
  }) async {
    await trackEvent('engagement', parameters: {
      'engagement_type': engagementType,
      'target': target,
      ...?parameters,
    });
  }

  /// Update session metrics
  void _updateSessionMetrics() {
    if (_sessionStart == null) return;

    final sessionDuration = DateTime.now().difference(_sessionStart!).inSeconds;
    setSessionProperty('session_duration_seconds', sessionDuration);
    setSessionProperty('total_events', _events.length);
    setSessionProperty('unique_events', _eventCounts.length);
  }

  /// Send event to analytics service
  Future<void> _sendEventToAnalytics(MonitoringEvent event) async {
    // In a real app, this would send to analytics service
    // like Firebase Analytics, Amplitude, Mixpanel, etc.
    // For now, we'll just log it
    
    if (kDebugMode) {
      developer.log('Sending to analytics: ${json.encode(event.toJson())}');
    }

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
  }

  /// Get session info
  Map<String, dynamic> getSessionInfo() {
    return {
      'session_id': _sessionId,
      'user_id': _userId,
      'session_start': _sessionStart?.toIso8601String(),
      'session_duration_seconds': _sessionStart != null
          ? DateTime.now().difference(_sessionStart!).inSeconds
          : 0,
      'total_events': _events.length,
      'unique_events': _eventCounts.length,
      'user_properties': _userProperties,
      'session_properties': _sessionProperties,
    };
  }

  /// Get events
  List<MonitoringEvent> getEvents({String? eventName, int? limit}) {
    var events = _events;
    
    if (eventName != null) {
      events = events.where((e) => e.eventName == eventName).toList();
    }
    
    if (limit != null && limit! > 0) {
      events = events.take(limit!).toList();
    }
    
    return events;
  }

  /// Get event counts
  Map<String, int> getEventCounts() {
    return Map.from(_eventCounts);
  }

  /// Get performance metrics
  Map<String, double> getPerformanceMetrics() {
    return Map.from(_performanceMetrics);
  }

  /// Get user properties
  Map<String, dynamic> getUserProperties() {
    return Map.from(_userProperties);
  }

  /// Get session properties
  Map<String, dynamic> getSessionProperties() {
    return Map.from(_sessionProperties);
  }

  /// Export monitoring data
  Map<String, dynamic> exportData() {
    return {
      'session_info': getSessionInfo(),
      'events': _events.map((e) => e.toJson()).toList(),
      'event_counts': _eventCounts,
      'performance_metrics': _performanceMetrics,
      'user_properties': _userProperties,
      'session_properties': _sessionProperties,
      'export_timestamp': DateTime.now().toIso8601String(),
    };
  }

  /// Clear all monitoring data
  void clearAll() {
    _events.clear();
    _eventCounts.clear();
    _performanceMetrics.clear();
    _sessionProperties.clear();
    
    if (kDebugMode) {
      developer.log('Monitoring data cleared');
    }
  }

  /// End current session
  Future<void> endSession() async {
    if (_sessionStart == null) return;

    final sessionDuration = DateTime.now().difference(_sessionStart!).inSeconds;
    
    await trackEvent('session_end', {
      'session_id': _sessionId,
      'session_duration_seconds': sessionDuration,
      'total_events': _events.length,
      'unique_events': _eventCounts.length,
    });

    _sessionTimer?.cancel();
    _sessionStart = null;
  }

  /// Start new session
  Future<void> startNewSession() async {
    await endSession();
    await _startNewSession();
  }

  /// Dispose resources
  void dispose() {
    _sessionTimer?.cancel();
    endSession();
    _isInitialized = false;
  }
}

/// Monitoring event model
class MonitoringEvent {
  final String eventName;
  final DateTime timestamp;
  final Map<String, dynamic> parameters;
  final Map<String, dynamic> userProperties;
  final Map<String, dynamic> sessionProperties;

  MonitoringEvent(
    this.eventName,
    this.timestamp,
    this.parameters,
    this.userProperties,
    this.sessionProperties,
  );

  Map<String, dynamic> toJson() {
    return {
      'event_name': eventName,
      'timestamp': timestamp.toIso8601String(),
      'parameters': parameters,
      'user_properties': userProperties,
      'session_properties': sessionProperties,
    };
  }
}

/// Monitoring service provider for Riverpod
final monitoringServiceProvider = Provider<MonitoringService>(
  (ref) {
    final service = MonitoringService();
    service.initialize();
    return service;
  },
);

/// Monitoring widget for easy tracking
class MonitoringWidget extends ConsumerWidget {
  final Widget child;
  final String? screenName;
  final bool trackScreenViews;

  const MonitoringWidget({
    super.key,
    required this.child,
    this.screenName,
    this.trackScreenViews = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final monitoring = ref.watch(monitoringServiceProvider);

    // Track screen view if enabled
    if (trackScreenViews && screenName != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        monitoring.trackScreenView(screenName!);
      });
    }

    return child;
  }
}

/// Tracking wrapper for widgets
class TrackingWrapper extends StatelessWidget {
  final Widget child;
  final String eventName;
  final Map<String, dynamic>? parameters;

  const TrackingWrapper({
    super.key,
    required this.child,
    required this.eventName,
    this.parameters,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref) {
        final monitoring = ref.watch(monitoringServiceProvider);

        return GestureDetector(
          onTap: () {
            monitoring.trackUserInteraction('tap', parameters: {
              'widget': eventName,
              ...?parameters,
            });
          },
          onLongPress: () {
            monitoring.trackUserInteraction('long_press', parameters: {
              'widget': eventName,
              ...?parameters,
            });
          },
          child: child,
        );
      },
    );
  }
}

/// Button tracking wrapper
class TrackedButton extends StatelessWidget {
  final String buttonName;
  final String? screen;
  final VoidCallback? onPressed;
  final Widget child;
  final Map<String, dynamic>? parameters;

  const TrackedButton({
    super.key,
    required this.buttonName,
    this.screen,
    this.onPressed,
    required this.child,
    this.parameters,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref) {
        final monitoring = ref.watch(monitoringServiceProvider);

        return ElevatedButton(
          onPressed: () {
            monitoring.trackButtonClick(buttonName, screen: screen, parameters: parameters);
            onPressed?.call();
          },
          child: child,
        );
      },
    );
  }
}

/// Performance tracking utility
class PerformanceTracker {
  final MonitoringService _monitoring;
  final String operationName;
  Stopwatch? _stopwatch;

  PerformanceTracker(this._monitoring, this.operationName) {
    _stopwatch = Stopwatch()..start();
  }

  /// End tracking and record performance
  void end({Map<String, dynamic>? additionalData}) {
    if (_stopwatch == null) return;

    _stopwatch!.stop();
    final duration = _stopwatch!.elapsed;

    _monitoring.trackPerformance(
      '${operationName}_duration',
      duration.inMilliseconds.toDouble(),
      unit: 'ms',
      parameters: additionalData,
    );

    _stopwatch = null;
  }

  /// Measure execution time of a function
  T measure<T>(T Function() function, {Map<String, dynamic>? additionalData}) {
    final tracker = PerformanceTracker(_monitoring, operationName);
    try {
      final result = function();
      tracker.end(additionalData: additionalData);
      return result;
    } catch (e) {
      tracker.end(additionalData: {'error': e.toString()});
      rethrow;
    }
  }
}

/// Analytics utilities
class AnalyticsUtils {
  static Future<void> trackUserJourney(List<String> screens, MonitoringService monitoring) async {
    for (final screen in screens) {
      await monitoring.trackScreenView(screen);
      await Future.delayed(const Duration(milliseconds: 500));
    }
  }

  static Future<void> trackFunnelStep(String funnelName, String step, MonitoringService monitoring) async {
    await monitoring.trackEvent('funnel_step', parameters: {
      'funnel_name': funnelName,
      'step': step,
    });
  }

  static Future<void> trackRetention(String action, MonitoringService monitoring) async {
    await monitoring.trackEvent('retention', parameters: {
      'action': action,
    });
  }

  static Future<void> trackFeatureUsage(String featureName, MonitoringService monitoring) async {
    await monitoring.trackEvent('feature_usage', parameters: {
      'feature_name': featureName,
    });
  }
}
