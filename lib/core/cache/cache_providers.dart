import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'cache_manager.dart';
import 'image_cache.dart';

/// Riverpod provider for cache manager
final cacheManagerProvider = Provider<CacheManager>((ref) {
  final cacheManager = CacheManager();
  
  // Initialize the cache manager
  cacheManager.initialize();
  
  // Dispose when provider is disposed
  ref.onDispose(() => cacheManager.dispose());
  
  return cacheManager;
});

/// Riverpod provider for image cache manager
final imageCacheManagerProvider = Provider<ImageCacheManager>((ref) {
  final imageCacheManager = ImageCacheManager();
  
  // Initialize the image cache manager
  imageCacheManager.initialize();
  
  // Dispose when provider is disposed
  ref.onDispose(() => imageCacheManager.dispose());
  
  return imageCacheManager;
});

/// Riverpod provider for cache statistics
final cacheStatsProvider = Provider<CacheStats>((ref) {
  final cacheManager = ref.watch(cacheManagerProvider);
  return cacheManager.getStats();
});

/// Riverpod provider for image cache statistics
final imageCacheStatsProvider = Provider<Future<ImageCacheStats>>((ref) {
  final imageCacheManager = ref.watch(imageCacheManagerProvider);
  return imageCacheManager.getStats();
});
