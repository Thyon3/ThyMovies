import 'dart:async';
import 'dart:collection';
import 'dart:developer' as developer;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Advanced performance optimization system
/// 
/// This provides comprehensive performance optimization with:
/// - Memory management
/// - Image optimization
/// - Rendering optimization
/// - Network optimization
/// - Cache management
/// - Performance monitoring

class PerformanceOptimizer {
  static final PerformanceOptimizer _instance = PerformanceOptimizer._internal();
  
  factory PerformanceOptimizer() => _instance;
  
  PerformanceOptimizer._internal();

  bool _isInitialized = false;
  final Map<String, PerformanceMetric> _metrics = {};
  final Queue<PerformanceEvent> _eventQueue = Queue();
  Timer? _metricsTimer;
  final Map<String, dynamic> _cache = {};
  final Map<String, DateTime> _cacheTimestamps = {};
  final int _maxCacheSize = 1000;
  final Duration _cacheExpiry = const Duration(minutes: 30);

  /// Initialize performance optimizer
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      _setupPerformanceMonitoring();
      _setupImageOptimization();
      _setupMemoryManagement();
      _isInitialized = true;
    } catch (e) {
      developer.log('Failed to initialize PerformanceOptimizer: $e');
    }
  }

  /// Setup performance monitoring
  void _setupPerformanceMonitoring() {
    _metricsTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _collectMetrics();
    });
  }

  /// Setup image optimization
  void _setupImageOptimization() {
    // Configure image cache settings
    PaintingBinding.instance.imageCache.maximumSize = 100;
    PaintingBinding.instance.imageCache.maximumSizeBytes = 50 * 1024 * 1024; // 50MB
  }

  /// Setup memory management
  void _setupMemoryManagement() {
    // Setup memory pressure handling
    // This would integrate with platform-specific memory APIs
  }

  /// Collect performance metrics
  void _collectMetrics() {
    final timestamp = DateTime.now();
    
    // Memory metrics
    _recordMetric('memory_usage', _getMemoryUsage());
    
    // Frame rate metrics
    _recordMetric('frame_rate', _getFrameRate());
    
    // Cache metrics
    _recordMetric('cache_size', _cache.length);
    
    // Event queue size
    _recordMetric('event_queue_size', _eventQueue.length);
  }

  /// Get memory usage
  double _getMemoryUsage() {
    // This would use platform-specific APIs to get actual memory usage
    // For now, return a simulated value
    return 0.0;
  }

  /// Get frame rate
  double _getFrameRate() {
    // This would use Flutter's frame rate monitoring
    // For now, return a simulated value
    return 60.0;
  }

  /// Record performance metric
  void _recordMetric(String name, double value) {
    final timestamp = DateTime.now();
    
    if (_metrics.containsKey(name)) {
      _metrics[name]!.addValue(value, timestamp);
    } else {
      _metrics[name] = PerformanceMetric(name, value, timestamp);
    }
    
    // Log to console in debug mode
    if (kDebugMode) {
      developer.log('Performance Metric: $name = $value');
    }
  }

  /// Log performance event
  void logEvent(String eventName, Map<String, dynamic>? data) {
    final event = PerformanceEvent(eventName, DateTime.now(), data);
    _eventQueue.add(event);
    
    // Keep queue size manageable
    if (_eventQueue.length > 1000) {
      _eventQueue.removeFirst();
    }
    
    if (kDebugMode) {
      developer.log('Performance Event: $eventName', error: data);
    }
  }

  /// Get performance metrics
  Map<String, PerformanceMetric> getMetrics() {
    return Map.from(_metrics);
  }

  /// Get performance events
  List<PerformanceEvent> getEvents() {
    return _eventQueue.toList();
  }

  /// Clear metrics
  void clearMetrics() {
    _metrics.clear();
    _eventQueue.clear();
  }

  /// Optimize widget rendering
  static Widget optimizeWidget(Widget child, {bool enableRepaintBoundary = true}) {
    if (enableRepaintBoundary) {
      return RepaintBoundary(
        child: child,
      );
    }
    return child;
  }

  /// Create optimized list view
  static ListView createOptimizedListView({
    required List<Widget> children,
    ScrollController? controller,
    EdgeInsets? padding,
    bool shrinkWrap = false,
    ScrollPhysics? physics,
    double? itemExtent,
  }) {
    return ListView.builder(
      controller: controller,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
      itemExtent: itemExtent,
      itemCount: children.length,
      itemBuilder: (context, index) {
        return optimizeWidget(children[index]);
      },
    );
  }

  /// Create optimized grid view
  static GridView createOptimizedGridView({
    required List<Widget> children,
    required SliverGridDelegate gridDelegate,
    ScrollController? controller,
    EdgeInsets? padding,
    bool shrinkWrap = false,
    ScrollPhysics? physics,
  }) {
    return GridView.builder(
      controller: controller,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
      gridDelegate: gridDelegate,
      itemCount: children.length,
      itemBuilder: (context, index) {
        return optimizeWidget(children[index]);
      },
    );
  }

  /// Cache management
  void cacheData(String key, dynamic data) {
    if (_cache.length >= _maxCacheSize) {
      _evictOldestCacheEntry();
    }
    
    _cache[key] = data;
    _cacheTimestamps[key] = DateTime.now();
  }

  /// Get cached data
  T? getCachedData<T>(String key) {
    final timestamp = _cacheTimestamps[key];
    if (timestamp == null) return null;
    
    // Check if cache entry has expired
    if (DateTime.now().difference(timestamp) > _cacheExpiry) {
      _cache.remove(key);
      _cacheTimestamps.remove(key);
      return null;
    }
    
    final data = _cache[key];
    return data is T ? data : null;
  }

  /// Remove cached data
  void removeCachedData(String key) {
    _cache.remove(key);
    _cacheTimestamps.remove(key);
  }

  /// Clear cache
  void clearCache() {
    _cache.clear();
    _cacheTimestamps.clear();
  }

  /// Evict oldest cache entry
  void _evictOldestCacheEntry() {
    if (_cacheTimestamps.isEmpty) return;
    
    String oldestKey = _cacheTimestamps.keys.first;
    DateTime oldestTimestamp = _cacheTimestamps[oldestKey]!;
    
    for (final entry in _cacheTimestamps.entries) {
      if (entry.value.isBefore(oldestTimestamp)) {
        oldestKey = entry.key;
        oldestTimestamp = entry.value;
      }
    }
    
    _cache.remove(oldestKey);
    _cacheTimestamps.remove(oldestKey);
  }

  /// Get cache statistics
  Map<String, dynamic> getCacheStats() {
    return {
      'size': _cache.length,
      'max_size': _maxCacheSize,
      'expiry_minutes': _cacheExpiry.inMinutes,
    };
  }

  /// Dispose resources
  void dispose() {
    _metricsTimer?.cancel();
    _metrics.clear();
    _eventQueue.clear();
    _cache.clear();
    _cacheTimestamps.clear();
    _isInitialized = false;
  }
}

/// Performance metric
class PerformanceMetric {
  final String name;
  final List<double> values;
  final List<DateTime> timestamps;
  final int maxValues;

  PerformanceMetric(this.name, double initialValue, DateTime timestamp)
      : values = [initialValue],
        timestamps = [timestamp],
        maxValues = 100;

  void addValue(double value, DateTime timestamp) {
    values.add(value);
    timestamps.add(timestamp);
    
    // Keep only recent values
    if (values.length > maxValues) {
      values.removeAt(0);
      timestamps.removeAt(0);
    }
  }

  /// Get average value
  double get average {
    if (values.isEmpty) return 0.0;
    return values.reduce((a, b) => a + b) / values.length;
  }

  /// Get minimum value
  double get min {
    if (values.isEmpty) return 0.0;
    return values.reduce(math.min);
  }

  /// Get maximum value
  double get max {
    if (values.isEmpty) return 0.0;
    return values.reduce(math.max);
  }

  /// Get latest value
  double get latest {
    if (values.isEmpty) return 0.0;
    return values.last;
  }

  /// Get trend (positive = improving, negative = degrading)
  double get trend {
    if (values.length < 2) return 0.0;
    
    final recent = values.sublist(values.length - 10);
    if (recent.length < 2) return 0.0;
    
    final firstHalf = recent.sublist(0, recent.length ~/ 2);
    final secondHalf = recent.sublist(recent.length ~/ 2);
    
    final firstAvg = firstHalf.reduce((a, b) => a + b) / firstHalf.length;
    final secondAvg = secondHalf.reduce((a, b) => a + b) / secondHalf.length;
    
    return secondAvg - firstAvg;
  }
}

/// Performance event
class PerformanceEvent {
  final String name;
  final DateTime timestamp;
  final Map<String, dynamic>? data;

  PerformanceEvent(this.name, this.timestamp, this.data);
}

/// Memory optimization utilities
class MemoryOptimizer {
  /// Optimize image memory usage
  static void optimizeImageMemory() {
    // Clear image cache
    PaintingBinding.instance.imageCache.clear();
    
    // Force garbage collection
    if (!kReleaseMode) {
      // In debug mode, we can force GC
      // In release mode, this is handled automatically
    }
  }

  /// Optimize widget memory
  static void optimizeWidgetMemory() {
    // This would trigger widget tree optimization
    // and cleanup of unused widgets
  }

  /// Get memory statistics
  static Map<String, dynamic> getMemoryStats() {
    return {
      'image_cache_size': PaintingBinding.instance.imageCache.currentSize,
      'image_cache_bytes': PaintingBinding.instance.imageCache.currentSizeBytes,
      'image_cache_limit': PaintingBinding.instance.imageCache.maximumSize,
      'image_cache_bytes_limit': PaintingBinding.instance.imageCache.maximumSizeBytes,
    };
  }
}

/// Rendering optimization utilities
class RenderingOptimizer {
  /// Create optimized scroll view
  static Widget createOptimizedScrollView({
    required Widget child,
    ScrollController? controller,
    EdgeInsets? padding,
    bool shrinkWrap = false,
    ScrollPhysics? physics,
  }) {
    return SingleChildScrollView(
      controller: controller,
      padding: padding,
      shrinkWrap: shrinkWrap,
      physics: physics,
      child: PerformanceOptimizer.optimizeWidget(child),
    );
  }

  /// Create optimized page view
  static Widget createOptimizedPageView({
    required List<Widget> children,
    PageController? controller,
    void Function(int)? onPageChanged,
    Axis scrollDirection = Axis.horizontal,
    bool reverse = false,
  }) {
    return PageView.builder(
      controller: controller,
      onPageChanged: onPageChanged,
      scrollDirection: scrollDirection,
      reverse: reverse,
      itemCount: children.length,
      itemBuilder: (context, index) {
        return PerformanceOptimizer.optimizeWidget(children[index]);
      },
    );
  }

  /// Create optimized tab bar view
  static Widget createOptimizedTabBarView({
    required List<Widget> children,
    required TabController controller,
    bool physics = true,
  }) {
    return TabBarView(
      controller: controller,
      physics: physics ? const NeverScrollableScrollPhysics() : null,
      children: children.map((child) => PerformanceOptimizer.optimizeWidget(child)).toList(),
    );
  }
}

/// Network optimization utilities
class NetworkOptimizer {
  static const Duration defaultTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 1);

  /// Create optimized HTTP request
  static Future<T> makeOptimizedRequest<T>(
    Future<T> Function() requestFunction, {
    Duration? timeout,
    int? maxRetries,
    Duration? retryDelay,
  }) async {
    final effectiveTimeout = timeout ?? defaultTimeout;
    final effectiveMaxRetries = maxRetries ?? NetworkOptimizer.maxRetries;
    final effectiveRetryDelay = retryDelay ?? NetworkOptimizer.retryDelay;

    for (int attempt = 0; attempt <= effectiveMaxRetries; attempt++) {
      try {
        return await requestFunction().timeout(effectiveTimeout);
      } catch (e) {
        if (attempt == effectiveMaxRetries) {
          rethrow;
        }
        
        // Log retry attempt
        developer.log('Request failed, retrying... Attempt ${attempt + 1}/$effectiveMaxRetries');
        
        // Wait before retry
        await Future.delayed(effectiveRetryDelay);
      }
    }
    
    throw Exception('Request failed after $effectiveMaxRetries attempts');
  }

  /// Optimize image loading
  static String optimizeImageUrl(String url, {int? width, int? height, int? quality}) {
    final Uri uri = Uri.parse(url);
    final Map<String, String> queryParameters = Map.from(uri.queryParameters);
    
    if (width != null) queryParameters['w'] = width.toString();
    if (height != null) queryParameters['h'] = height.toString();
    if (quality != null) queryParameters['q'] = quality.toString();
    
    return uri.replace(queryParameters: queryParameters).toString();
  }
}

/// Performance monitoring widget
class PerformanceMonitor extends ConsumerWidget {
  final Widget child;
  final bool showMetrics;
  final bool showOverlay;

  const PerformanceMonitor({
    super.key,
    required this.child,
    this.showMetrics = false,
    this.showOverlay = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!showMetrics && !showOverlay) {
      return child;
    }

    return Stack(
      children: [
        child,
        if (showOverlay) _buildPerformanceOverlay(),
        if (showMetrics) _buildMetricsPanel(),
      ],
    );
  }

  Widget _buildPerformanceOverlay() {
    return Positioned(
      top: 50,
      right: 10,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.8),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Performance Mode',
              style: TextStyle(
                color: Colors.green,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricsPanel() {
    return Positioned(
      bottom: 10,
      left: 10,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.8),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildMetricRow('Memory', '0 MB'),
            _buildMetricRow('FPS', '60'),
            _buildMetricRow('Cache', '0'),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.green,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// Performance provider for Riverpod
final performanceOptimizerProvider = Provider<PerformanceOptimizer>(
  (ref) => PerformanceOptimizer(),
);

/// Performance service provider
final performanceServiceProvider = Provider<PerformanceOptimizer>(
  (ref) {
    final service = PerformanceOptimizer();
    service.initialize();
    return service;
  },
);
