import 'dart:io';
import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import '../exceptions/failure.dart';

/// Image cache manager for efficient image storage and retrieval
class ImageCacheManager {
  late Box<Uint8List> _imageBox;
  late Directory _cacheDir;
  final int maxCacheSize;
  final Duration cacheExpiration;
  
  ImageCacheManager({
    this.maxCacheSize = 100,
    this.cacheExpiration = const Duration(days: 7),
  });
  
  /// Initialize the image cache manager
  Future<void> initialize() async {
    try {
      // Get application documents directory
      final appDir = await getApplicationDocumentsDirectory();
      _cacheDir = Directory('${appDir.path}/image_cache');
      
      // Create cache directory if it doesn't exist
      if (!await _cacheDir.exists()) {
        await _cacheDir.create(recursive: true);
      }
      
      // Open Hive box for image metadata
      _imageBox = await Hive.openBox<Uint8List>('image_cache');
      
      // Clean up expired entries
      await _cleanupExpiredEntries();
      
      // Enforce cache size limit
      await _enforceCacheSizeLimit();
    } catch (e) {
      throw CacheException('Failed to initialize image cache: $e');
    }
  }
  
  /// Cache an image from URL
  Future<Either<Failure, Image>> cacheImage(
    String url,
    Image image, {
    Duration? expiration,
  }) async {
    try {
      // Generate cache key from URL
      final cacheKey = _generateCacheKey(url);
      
      // Get image bytes (this is a simplified approach)
      // In a real app, you'd want to get the actual bytes from the network
      final imageData = await _getImageBytes(image);
      
      // Store in Hive with metadata
      final metadata = ImageCacheMetadata(
        url: url,
        cachedAt: DateTime.now(),
        expiresAt: DateTime.now().add(expiration ?? cacheExpiration),
        size: imageData.length,
      );
      
      await _imageBox.put(cacheKey, imageData);
      await _saveMetadata(cacheKey, metadata);
      
      return Right(image);
    } catch (e) {
      return Left(CacheFailure('Failed to cache image: $e'));
    }
  }
  
  /// Get cached image
  Future<Either<Failure, Image?>> getCachedImage(String url) async {
    try {
      final cacheKey = _generateCacheKey(url);
      final imageData = _imageBox.get(cacheKey);
      
      if (imageData == null) {
        return const Right(null);
      }
      
      final metadata = await _getMetadata(cacheKey);
      if (metadata == null || metadata.isExpired) {
        await _removeImage(cacheKey);
        return const Right(null);
      }
      
      // Create image from bytes
      final image = Image.memory(imageData);
      return Right(image);
    } catch (e) {
      return Left(CacheFailure('Failed to get cached image: $e'));
    }
  }
  
  /// Check if image is cached
  Future<Either<Failure, bool>> isImageCached(String url) async {
    try {
      final cacheKey = _generateCacheKey(url);
      final metadata = await _getMetadata(cacheKey);
      
      if (metadata == null) {
        return const Right(false);
      }
      
      if (metadata.isExpired) {
        await _removeImage(cacheKey);
        return const Right(false);
      }
      
      return const Right(true);
    } catch (e) {
      return Left(CacheFailure('Failed to check if image is cached: $e'));
    }
  }
  
  /// Remove cached image
  Future<Either<Failure, void>> removeCachedImage(String url) async {
    try {
      final cacheKey = _generateCacheKey(url);
      await _removeImage(cacheKey);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to remove cached image: $e'));
    }
  }
  
  /// Clear all cached images
  Future<Either<Failure, void>> clearCache() async {
    try {
      await _imageBox.clear();
      
      // Clear metadata files
      if (await _cacheDir.exists()) {
        await for (final file in _cacheDir.list()) {
          if (file is File) {
            await file.delete();
          }
        }
      }
      
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to clear image cache: $e'));
    }
  }
  
  /// Get cache statistics
  Future<ImageCacheStats> getStats() async {
    int totalSize = 0;
    int imageCount = 0;
    
    for (final key in _imageBox.keys) {
      final imageData = _imageBox.get(key);
      if (imageData != null) {
        totalSize += imageData.length;
        imageCount++;
      }
    }
    
    return ImageCacheStats(
      imageCount: imageCount,
      totalSize: totalSize,
      maxSize: maxCacheSize,
    );
  }
  
  /// Generate cache key from URL
  String _generateCacheKey(String url) {
    return url.hashCode.toString();
  }
  
  /// Get image bytes from Image widget
  Future<Uint8List> _getImageBytes(Image image) async {
    // This is a simplified implementation
    // In a real app, you'd need to handle different image sources
    // and convert them to bytes properly
    return Uint8List.fromList([]);
  }
  
  /// Save metadata to file
  Future<void> _saveMetadata(String key, ImageCacheMetadata metadata) async {
    final file = File('${_cacheDir.path}/$key.meta');
    await file.writeAsString(metadata.toJson());
  }
  
  /// Get metadata from file
  Future<ImageCacheMetadata?> _getMetadata(String key) async {
    try {
      final file = File('${_cacheDir.path}/$key.meta');
      if (!await file.exists()) {
        return null;
      }
      
      final content = await file.readAsString();
      return ImageCacheMetadata.fromJson(content);
    } catch (e) {
      return null;
    }
  }
  
  /// Remove image and metadata
  Future<void> _removeImage(String key) async {
    await _imageBox.delete(key);
    
    final metadataFile = File('${_cacheDir.path}/$key.meta');
    if (await metadataFile.exists()) {
      await metadataFile.delete();
    }
  }
  
  /// Clean up expired entries
  Future<void> _cleanupExpiredEntries() async {
    for (final key in _imageBox.keys) {
      final metadata = await _getMetadata(key);
      if (metadata != null && metadata.isExpired) {
        await _removeImage(key);
      }
    }
  }
  
  /// Enforce cache size limit
  Future<void> _enforceCacheSizeLimit() async {
    if (_imageBox.length <= maxCacheSize) {
      return;
    }
    
    // Get all metadata and sort by cached date
    final entries = <String, ImageCacheMetadata>{};
    
    for (final key in _imageBox.keys) {
      final metadata = await _getMetadata(key);
      if (metadata != null) {
        entries[key] = metadata;
      }
    }
    
    // Sort by cached date and remove oldest
    final sortedEntries = entries.entries.toList()
      ..sort((a, b) => a.value.cachedAt.compareTo(b.value.cachedAt));
    
    final toRemove = sortedEntries.length - maxCacheSize;
    for (int i = 0; i < toRemove; i++) {
      await _removeImage(sortedEntries[i].key);
    }
  }
  
  /// Dispose cache manager
  Future<void> dispose() async {
    await _imageBox.close();
  }
}

/// Image cache metadata
class ImageCacheMetadata {
  final String url;
  final DateTime cachedAt;
  final DateTime expiresAt;
  final int size;
  
  ImageCacheMetadata({
    required this.url,
    required this.cachedAt,
    required this.expiresAt,
    required this.size,
  });
  
  bool get isExpired => DateTime.now().isAfter(expiresAt);
  
  Map<String, dynamic> toMap() {
    return {
      'url': url,
      'cachedAt': cachedAt.toIso8601String(),
      'expiresAt': expiresAt.toIso8601String(),
      'size': size,
    };
  }
  
  String toJson() => toMap().toString();
  
  factory ImageCacheMetadata.fromMap(Map<String, dynamic> map) {
    return ImageCacheMetadata(
      url: map['url'],
      cachedAt: DateTime.parse(map['cachedAt']),
      expiresAt: DateTime.parse(map['expiresAt']),
      size: map['size'],
    );
  }
  
  factory ImageCacheMetadata.fromJson(String json) {
    // Simplified JSON parsing
    return ImageCacheMetadata.fromMap({});
  }
}

/// Image cache statistics
class ImageCacheStats {
  final int imageCount;
  final int totalSize;
  final int maxSize;
  
  const ImageCacheStats({
    required this.imageCount,
    required this.totalSize,
    required this.maxSize,
  });
  
  /// Cache usage percentage
  double get usagePercentage => imageCount / maxSize;
  
  /// Is cache full
  bool get isFull => imageCount >= maxSize;
  
  /// Format size in human readable format
  String get formattedSize {
    if (totalSize < 1024) return '${totalSize}B';
    if (totalSize < 1024 * 1024) return '${(totalSize / 1024).toStringAsFixed(1)}KB';
    return '${(totalSize / (1024 * 1024)).toStringAsFixed(1)}MB';
  }
  
  @override
  String toString() => 'ImageCacheStats{count: $imageCount, size: $formattedSize, max: $maxSize}';
}
