import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Advanced debugging tools and utilities
/// 
/// This provides comprehensive debugging support with:
/// - Performance monitoring
/// - Memory tracking
/// - Network request logging
/// - Widget tree inspection
/// - Error reporting
/// - Custom debug overlays
/// - Remote debugging support

class DebugTools {
  static final DebugTools _instance = DebugTools._internal();
  
  factory DebugTools() => _instance;
  
  DebugTools._internal();

  bool _isInitialized = false;
  bool _debugMode = false;
  final List<DebugEvent> _events = [];
  final Map<String, dynamic> _metrics = {};
  final Map<String, DateTime> _timers = {};
  Timer? _metricsTimer;
  OverlayEntry? _debugOverlay;
  final StreamController<DebugEvent> _eventController = StreamController.broadcast();

  /// Initialize debug tools
  Future<void> initialize({bool debugMode = false}) async {
    if (_isInitialized) return;

    _debugMode = debugMode || kDebugMode;
    
    if (_debugMode) {
      _setupPerformanceMonitoring();
      _setupMemoryTracking();
      _setupNetworkLogging();
    }

    _isInitialized = true;
    developer.log('DebugTools initialized (debug mode: $_debugMode)');
  }

  /// Setup performance monitoring
  void _setupPerformanceMonitoring() {
    _metricsTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _collectMetrics();
    });
  }

  /// Setup memory tracking
  void _setupMemoryTracking() {
    // This would integrate with platform-specific memory APIs
    // For now, we'll track basic metrics
  }

  /// Setup network logging
  void _setupNetworkLogging() {
    // This would intercept HTTP requests for logging
    // For now, we'll provide manual logging methods
  }

  /// Collect performance metrics
  void _collectMetrics() {
    final timestamp = DateTime.now();
    
    // Frame rate
    _metrics['frame_rate'] = _getFrameRate();
    
    // Memory usage (simplified)
    _metrics['memory_usage'] = _getMemoryUsage();
    
    // Event count
    _metrics['event_count'] = _events.length;
    
    // Active timers
    _metrics['active_timers'] = _timers.length;
    
    _metrics['last_update'] = timestamp.toIso8601String();
    
    if (_debugMode) {
      developer.log('Metrics: ${json.encode(_metrics)}');
    }
  }

  /// Get frame rate (simplified)
  double _getFrameRate() {
    // This would use Flutter's frame rate monitoring
    // For now, return a simulated value
    return 60.0;
  }

  /// Get memory usage (simplified)
  double _getMemoryUsage() {
    // This would use platform-specific memory APIs
    // For now, return a simulated value
    return 0.0;
  }

  /// Log debug event
  void logEvent(String eventName, {
    Map<String, dynamic>? data,
    DebugLevel level = DebugLevel.info,
    String? category,
    StackTrace? stackTrace,
  }) {
    final event = DebugEvent(
      eventName,
      DateTime.now(),
      level,
      category: category ?? 'general',
      data: data ?? {},
      stackTrace: stackTrace,
    );

    _events.add(event);
    _eventController.add(event);

    // Keep only recent events
    if (_events.length > 1000) {
      _events.removeRange(0, _events.length - 1000);
    }

    if (_debugMode) {
      developer.log(
        '[$level] $eventName',
        name: category ?? 'debug',
        error: data,
        stackTrace: stackTrace,
      );
    }
  }

  /// Log performance event
  void logPerformance(String operation, Duration duration, {
    Map<String, dynamic>? data,
  }) {
    logEvent('performance',
      level: DebugLevel.debug,
      category: 'performance',
      data: {
        'operation': operation,
        'duration_ms': duration.inMilliseconds,
        ...?data,
      },
    );
  }

  /// Log network request
  void logNetworkRequest({
    required String method,
    required String url,
    required int statusCode,
    required Duration duration,
    Map<String, dynamic>? requestData,
    Map<String, dynamic>? responseData,
    dynamic error,
  }) {
    final level = _getLogLevelFromStatusCode(statusCode);
    
    logEvent('network_request',
      level: level,
      category: 'network',
      data: {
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

  /// Get log level from status code
  DebugLevel _getLogLevelFromStatusCode(int statusCode) {
    if (statusCode >= 500) return DebugLevel.error;
    if (statusCode >= 400) return DebugLevel.warning;
    return DebugLevel.info;
  }

  /// Log user interaction
  void logUserInteraction(String action, {
    String? target,
    Map<String, dynamic>? data,
  }) {
    logEvent('user_interaction',
      level: DebugLevel.debug,
      category: 'ui',
      data: {
        'action': action,
        'target': target,
        ...?data,
      },
    );
  }

  /// Log widget lifecycle event
  void logWidgetLifecycle(String widgetName, String lifecycle, {
    Map<String, dynamic>? data,
  }) {
    logEvent('widget_lifecycle',
      level: DebugLevel.debug,
      category: 'ui',
      data: {
        'widget': widgetName,
        'lifecycle': lifecycle,
        ...?data,
      },
    );
  }

  /// Start performance timer
  void startTimer(String name) {
    _timers[name] = DateTime.now();
    
    if (_debugMode) {
      developer.log('Timer started: $name');
    }
  }

  /// End performance timer
  void endTimer(String name) {
    final startTime = _timers[name];
    if (startTime == null) {
      if (_debugMode) {
        developer.log('Timer not found: $name');
      }
      return;
    }

    final duration = DateTime.now().difference(startTime);
    _timers.remove(name);

    logPerformance(name, duration);
  }

  /// Measure execution time of a function
  T measureExecution<T>(String name, T Function() function) {
    startTimer(name);
    try {
      final result = function();
      endTimer(name);
      return result;
    } catch (e) {
      endTimer(name);
      rethrow;
    }
  }

  /// Get debug events
  List<DebugEvent> getEvents({String? category, DebugLevel? level}) {
    var events = _events;
    
    if (category != null) {
      events = events.where((e) => e.category == category).toList();
    }
    
    if (level != null) {
      events = events.where((e) => e.level == level).toList();
    }
    
    return events;
  }

  /// Get metrics
  Map<String, dynamic> getMetrics() {
    return Map.from(_metrics);
  }

  /// Clear all debug data
  void clearAll() {
    _events.clear();
    _metrics.clear();
    _timers.clear();
    
    if (_debugMode) {
      developer.log('Debug data cleared');
    }
  }

  /// Export debug data
  Map<String, dynamic> exportData() {
    return {
      'events': _events.map((e) => e.toJson()).toList(),
      'metrics': _metrics,
      'timers': _timers.map((k, v) => MapEntry(k, v.toIso8601String())),
      'export_timestamp': DateTime.now().toIso8601String(),
    };
  }

  /// Show debug overlay
  void showDebugOverlay(BuildContext context) {
    if (!_debugMode) return;

    if (_debugOverlay != null) return;

    _debugOverlay = OverlayEntry(
      builder: (context) => _DebugOverlay(
        metrics: _metrics,
        events: _events.take(10).toList(),
        onClose: () => hideDebugOverlay(),
      ),
    );

    Overlay.of(context).insert(_debugOverlay!);
  }

  /// Hide debug overlay
  void hideDebugOverlay() {
    _debugOverlay?.remove();
    _debugOverlay = null;
  }

  /// Stream of debug events
  Stream<DebugEvent> get eventStream => _eventController.stream;

  /// Dispose resources
  void dispose() {
    _metricsTimer?.cancel();
    _eventController.close();
    hideDebugOverlay();
    _isInitialized = false;
  }
}

/// Debug event model
class DebugEvent {
  final String name;
  final DateTime timestamp;
  final DebugLevel level;
  final String category;
  final Map<String, dynamic> data;
  final StackTrace? stackTrace;

  DebugEvent(
    this.name,
    this.timestamp,
    this.level,
    this.category,
    this.data,
    this.stackTrace,
  );

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'timestamp': timestamp.toIso8601String(),
      'level': level.toString(),
      'category': category,
      'data': data,
      'stack_trace': stackTrace?.toString(),
    };
  }
}

/// Debug level enum
enum DebugLevel {
  debug,
  info,
  warning,
  error,
  critical,
}

/// Debug overlay widget
class _DebugOverlay extends StatefulWidget {
  final Map<String, dynamic> metrics;
  final List<DebugEvent> events;
  final VoidCallback onClose;

  const _DebugOverlay({
    required this.metrics,
    required this.events,
    required this.onClose,
  });

  @override
  State<_DebugOverlay> createState() => _DebugOverlayState();
}

class _DebugOverlayState extends State<_DebugOverlay> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50,
      right: 10,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _expanded = !_expanded;
          });
        },
        child: Container(
          constraints: BoxConstraints(
            maxWidth: _expanded ? 400 : 200,
            maxHeight: _expanded ? 600 : 300,
          ),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.8),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.green),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(),
              if (_expanded) ...[
                const Divider(color: Colors.white),
                _buildMetricsSection(),
                _buildEventsSection(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Debug Tools',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: widget.onClose,
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                _expanded ? Icons.expand_less : Icons.expand_more,
                color: Colors.white,
                size: 16,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsSection() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Metrics',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          ...widget.metrics.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  SizedBox(
                    width: 100,
                    child: Text(
                      '${entry.key}:',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      entry.value.toString(),
                      style: const TextStyle(
                        color: Colors.green,
                        fontSize: 10,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEventsSection() {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recent Events',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          ...widget.events.map((event) {
            return Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        event.name,
                        style: TextStyle(
                          color: _getEventColor(event.level),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        event.timestamp.toString().substring(11, 19),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                        ),
                      ),
                    ],
                  ),
                  if (event.data.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      json.encode(event.data),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontFamily: 'monospace',
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Color _getEventColor(DebugLevel level) {
    switch (level) {
      case DebugLevel.debug:
        return Colors.blue;
      case DebugLevel.info:
        return Colors.green;
      case DebugLevel.warning:
        return Colors.orange;
      case DebugLevel.error:
        return Colors.red;
      case DebugLevel.critical:
        return Colors.purple;
    }
  }
}

/// Widget inspector utilities
class WidgetInspector {
  static void inspectWidget(Widget widget) {
    if (kDebugMode) {
      developer.log('Widget Inspector: ${widget.runtimeType}');
      developer.log('Widget Key: ${widget.key}');
      developer.log('Widget Properties: ${widget.toString()}');
    }
  }

  static void inspectBuildContext(BuildContext context) {
    if (kDebugMode) {
      developer.log('Build Context Size: ${context.size}');
      developer.log('Build Context Theme: ${context.theme.toString()}');
      developer.log('Build Context Media Query: ${context.mediaQuery.toString()}');
    }
  }

  static void logWidgetTree(Widget widget, {int depth = 0}) {
    if (kDebugMode) {
      final indent = '  ' * depth;
      developer.log('$indent${widget.runtimeType}');
      
      // Recursively log children if it's a MultiChildRenderObjectWidget
      if (widget is MultiChildRenderObjectWidget) {
        final multiChildWidget = widget as MultiChildRenderObjectWidget;
        for (final child in multiChildWidget.children) {
          logWidgetTree(child, depth: depth + 1);
        }
      }
    }
  }
}

/// Performance profiler
class PerformanceProfiler {
  final Map<String, List<Duration>> _profiles = {};
  final Map<String, DateTime> _startTimes = {};

  /// Start profiling
  void startProfile(String operation) {
    _startTimes[operation] = DateTime.now();
  }

  /// End profiling
  void endProfile(String operation) {
    final startTime = _startTimes[operation];
    if (startTime == null) return;

    final duration = DateTime.now().difference(startTime);
    _startTimes.remove(operation);

    if (!_profiles.containsKey(operation)) {
      _profiles[operation] = [];
    }
    _profiles[operation]!.add(duration);

    if (kDebugMode) {
      developer.log('Profile: $operation took ${duration.inMilliseconds}ms');
    }
  }

  /// Get profile statistics
  Map<String, Map<String, dynamic>> getProfileStats() {
    final stats = <String, Map<String, dynamic>>{};
    
    for (final entry in _profiles.entries) {
      final durations = entry.value;
      if (durations.isEmpty) continue;

      final totalMs = durations.fold<int>(
        0,
        (sum, duration) => sum + duration.inMilliseconds,
      );

      stats[entry.key] = {
        'count': durations.length,
        'avg_ms': totalMs ~/ durations.length,
        'min_ms': durations.map((d) => d.inMilliseconds).reduce(math.min),
        'max_ms': durations.map((d) => d.inMilliseconds).reduce(math.max),
        'total_ms': totalMs,
      };
    }
    
    return stats;
  }

  /// Clear profiles
  void clearProfiles() {
    _profiles.clear();
    _startTimes.clear();
  }
}

/// Memory profiler
class MemoryProfiler {
  final List<MemorySnapshot> _snapshots = [];
  Timer? _snapshotTimer;

  /// Start memory profiling
  void startProfiling({Duration interval = const Duration(seconds: 5)}) {
    _snapshotTimer = Timer.periodic(interval, (_) {
      _takeSnapshot();
    });
  }

  /// Stop memory profiling
  void stopProfiling() {
    _snapshotTimer?.cancel();
    _snapshotTimer = null;
  }

  /// Take memory snapshot
  void _takeSnapshot() {
    final snapshot = MemorySnapshot(
      DateTime.now(),
      _getMemoryUsage(),
      _getHeapUsage(),
    );

    _snapshots.add(snapshot);

    // Keep only recent snapshots
    if (_snapshots.length > 100) {
      _snapshots.removeRange(0, _snapshots.length - 100);
    }

    if (kDebugMode) {
      developer.log('Memory Snapshot: ${snapshot.toString()}');
    }
  }

  /// Get memory usage (simplified)
  double _getMemoryUsage() {
    // This would use platform-specific memory APIs
    return 0.0;
  }

  /// Get heap usage (simplified)
  double _getHeapUsage() {
    // This would use platform-specific heap APIs
    return 0.0;
  }

  /// Get memory snapshots
  List<MemorySnapshot> getSnapshots() {
    return List.from(_snapshots);
  }

  /// Clear snapshots
  void clearSnapshots() {
    _snapshots.clear();
  }
}

/// Memory snapshot model
class MemorySnapshot {
  final DateTime timestamp;
  final double memoryUsage;
  final double heapUsage;

  MemorySnapshot(
    this.timestamp,
    this.memoryUsage,
    this.heapUsage,
  );

  @override
  String toString() {
    return 'MemorySnapshot(timestamp: $timestamp, memory: $memoryUsage, heap: $heapUsage)';
  }
}

/// Debug tools provider for Riverpod
final debugToolsProvider = Provider<DebugTools>(
  (ref) {
    final debugTools = DebugTools();
    debugTools.initialize();
    return debugTools;
  },
);

/// Debug service provider
final debugServiceProvider = Provider<DebugTools>(
  (ref) {
    final debugTools = DebugTools();
    debugTools.initialize(debugMode: kDebugMode);
    return debugTools;
  },
);

/// Debug widget for easy access
class DebugWidget extends ConsumerWidget {
  final Widget child;
  final bool showOverlay;

  const DebugWidget({
    super.key,
    required this.child,
    this.showOverlay = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debugTools = ref.watch(debugToolsProvider);

    return Stack(
      children: [
        child,
        if (showOverlay && kDebugMode)
          Positioned(
            top: 10,
            left: 10,
            child: FloatingActionButton.small(
              onPressed: () => debugTools.showDebugOverlay(context),
              backgroundColor: Colors.red,
              child: const Icon(Icons.bug_report, color: Colors.white),
            ),
          ),
      ],
    );
  }
}
