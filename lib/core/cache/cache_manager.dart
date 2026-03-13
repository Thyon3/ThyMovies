import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:hive/hive.dart';
import '../exceptions/failure.dart';

/// Cache configuration
class CacheConfig {
  final Duration defaultExpiration;
  final int maxCacheSize;
  final bool enableCompression;
  
  const CacheConfig({
    this.defaultExpiration = const Duration(hours: 1),
    this.maxCacheSize = 1000,
    this.enableCompression = true,
  });
}

/// Cache entry with expiration time
class CacheEntry<T> {
  final T data;
  final DateTime createdAt;
  final DateTime expiresAt;
  final String? etag;
  
  CacheEntry({
    required this.data,
    required this.createdAt,
    required this.expiresAt,
    this.etag,
  });
  
  /// Check if cache entry is expired
  bool get isExpired => DateTime.now().isAfter(expiresAt);
  
  /// Check if cache entry is valid
  bool get isValid => !isExpired;
  
  /// Create cache entry with default expiration
  factory CacheEntry.create(T data, Duration expiration, {String? etag}) {
    final now = DateTime.now();
    return CacheEntry(
      data: data,
      createdAt: now,
      expiresAt: now.add(expiration),
      etag: etag,
    );
  }
  
  /// Convert to map for storage
  Map<String, dynamic> toMap() {
    return {
      'data': data is String ? data : jsonEncode(data),
      'createdAt': createdAt.toIso8601String(),
      'expiresAt': expiresAt.toIso8601String(),
      'etag': etag,
      'dataType': T.toString(),
    };
  }
  
  /// Create from map
  factory CacheEntry.fromMap(Map<String, dynamic> map) {
    return CacheEntry(
      data: map['data'],
      createdAt: DateTime.parse(map['createdAt']),
      expiresAt: DateTime.parse(map['expiresAt']),
      etag: map['etag'],
    );
  }
}

/// Advanced cache manager using Hive for local storage
class CacheManager {
  final CacheConfig config;
  late Box<String> _cacheBox;
  
  CacheManager({CacheConfig? config}) : config = config ?? const CacheConfig();
  
  /// Initialize the cache manager
  Future<void> initialize() async {
    try {
      _cacheBox = await Hive.openBox<String>('app_cache');
      await _cleanupExpiredEntries();
    } catch (e) {
      throw CacheException('Failed to initialize cache: $e');
    }
  }
  
  /// Store data in cache
  Future<Either<Failure, void>> set<T>(
    String key,
    T data, {
    Duration? expiration,
    String? etag,
  }) async {
    try {
      final entry = CacheEntry.create(
        data,
        expiration ?? config.defaultExpiration,
        etag: etag,
      );
      
      final map = entry.toMap();
      await _cacheBox.put(key, jsonEncode(map));
      
      // Check cache size limit
      await _enforceCacheSizeLimit();
      
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to cache data: $e'));
    }
  }
  
  /// Retrieve data from cache
  Future<Either<Failure, T?>> get<T>(String key) async {
    try {
      final cachedData = _cacheBox.get(key);
      if (cachedData == null) {
        return const Right(null);
      }
      
      final map = jsonDecode(cachedData) as Map<String, dynamic>;
      final entry = CacheEntry.fromMap(map);
      
      if (entry.isExpired) {
        await _cacheBox.delete(key);
        return const Right(null);
      }
      
      return Right(entry.data as T);
    } catch (e) {
      return Left(CacheFailure('Failed to retrieve cached data: $e'));
    }
  }
  
  /// Check if key exists in cache and is not expired
  Future<Either<Failure, bool>> has(String key) async {
    try {
      final cachedData = _cacheBox.get(key);
      if (cachedData == null) {
        return const Right(false);
      }
      
      final map = jsonDecode(cachedData) as Map<String, dynamic>;
      final entry = CacheEntry.fromMap(map);
      
      if (entry.isExpired) {
        await _cacheBox.delete(key);
        return const Right(false);
      }
      
      return const Right(true);
    } catch (e) {
      return Left(CacheFailure('Failed to check cache: $e'));
    }
  }
  
  /// Remove specific key from cache
  Future<Either<Failure, void>> remove(String key) async {
    try {
      await _cacheBox.delete(key);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to remove cached data: $e'));
    }
  }
  
  /// Clear all cache
  Future<Either<Failure, void>> clear() async {
    try {
      await _cacheBox.clear();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to clear cache: $e'));
    }
  }
  
  /// Get cache statistics
  CacheStats getStats() {
    return CacheStats(
      size: _cacheBox.length,
      maxSize: config.maxCacheSize,
    );
  }
  
  /// Clean up expired entries
  Future<void> _cleanupExpiredEntries() async {
    final keys = _cacheBox.keys.toList();
    
    for (final key in keys) {
      final cachedData = _cacheBox.get(key);
      if (cachedData != null) {
        try {
          final map = jsonDecode(cachedData) as Map<String, dynamic>;
          final entry = CacheEntry.fromMap(map);
          
          if (entry.isExpired) {
            await _cacheBox.delete(key);
          }
        } catch (e) {
          // Remove corrupted entries
          await _cacheBox.delete(key);
        }
      }
    }
  }
  
  /// Enforce cache size limit by removing oldest entries
  Future<void> _enforceCacheSizeLimit() async {
    if (_cacheBox.length <= config.maxCacheSize) {
      return;
    }
    
    // Get all entries with their creation times
    final entries = <String, DateTime>{};
    
    for (final key in _cacheBox.keys) {
      final cachedData = _cacheBox.get(key);
      if (cachedData != null) {
        try {
          final map = jsonDecode(cachedData) as Map<String, dynamic>;
          final entry = CacheEntry.fromMap(map);
          entries[key] = entry.createdAt;
        } catch (e) {
          // Remove corrupted entries
          await _cacheBox.delete(key);
        }
      }
    }
    
    // Sort by creation time and remove oldest
    final sortedEntries = entries.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));
    
    final toRemove = sortedEntries.length - config.maxCacheSize;
    for (int i = 0; i < toRemove; i++) {
      await _cacheBox.delete(sortedEntries[i].key);
    }
  }
  
  /// Dispose cache manager
  Future<void> dispose() async {
    await _cacheBox.close();
  }
}

/// Cache statistics
class CacheStats {
  final int size;
  final int maxSize;
  
  const CacheStats({
    required this.size,
    required this.maxSize,
  });
  
  /// Cache usage percentage
  double get usagePercentage => size / maxSize;
  
  /// Is cache full
  bool get isFull => size >= maxSize;
  
  @override
  String toString() => 'CacheStats{size: $size, maxSize: $maxSize, usage: ${(usagePercentage * 100).toStringAsFixed(1)}%}';
}
