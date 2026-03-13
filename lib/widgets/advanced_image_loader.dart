import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Advanced image loading and caching system
/// 
/// This provides comprehensive image management with:
/// - Progressive loading
/// - Memory and disk caching
/// - Placeholder and error handling
/// - Image optimization
/// - Cache management
/// - Preloading capabilities

class AdvancedImageLoader {
  static final AdvancedImageLoader _instance = AdvancedImageLoader._internal();
  
  factory AdvancedImageLoader() => _instance;
  
  AdvancedImageLoader._internal();

  late CustomCacheManager _cacheManager;
  final Map<String, Completer<Uint8List>> _preloadOperations = {};
  final Map<String, ImageInfo> _memoryCache = {};
  final int _maxMemoryCacheSize = 100; // Maximum images in memory cache

  /// Initialize the image loader
  Future<void> initialize() async {
    final appDir = await getApplicationDocumentsDirectory();
    final cacheDir = Directory('${appDir.path}/image_cache');
    
    _cacheManager = CustomCacheManager(
      Config(
        'advancedImageCache',
        stalePeriod: const Duration(days: 7),
        maxNrOfCacheObjects: 1000,
        repo: JsonCacheInfoRepository(databaseName: 'advanced_image_cache'),
        fileService: HttpFileService(),
      ),
    );
  }

  /// Get cache manager
  CustomCacheManager get cacheManager => _cacheManager;

  /// Preload image
  Future<void> preloadImage(String imageUrl) async {
    if (_preloadOperations.containsKey(imageUrl)) {
      return;
    }

    final completer = Completer<Uint8List>();
    _preloadOperations[imageUrl] = completer;

    try {
      final file = await _cacheManager.getSingleFile(imageUrl);
      final bytes = await file.readAsBytes();
      completer.complete(bytes);
    } catch (e) {
      completer.completeError(e);
    } finally {
      _preloadOperations.remove(imageUrl);
    }
  }

  /// Get preloaded image bytes
  Future<Uint8List?> getPreloadedImage(String imageUrl) async {
    if (_preloadOperations.containsKey(imageUrl)) {
      return await _preloadOperations[imageUrl]!.future;
    }
    return null;
  }

  /// Add to memory cache
  void addToMemoryCache(String key, ImageInfo imageInfo) {
    if (_memoryCache.length >= _maxMemoryCacheSize) {
      _memoryCache.remove(_memoryCache.keys.first);
    }
    _memoryCache[key] = imageInfo;
  }

  /// Get from memory cache
  ImageInfo? getFromMemoryCache(String key) {
    return _memoryCache[key];
  }

  /// Clear memory cache
  void clearMemoryCache() {
    _memoryCache.clear();
  }

  /// Clear disk cache
  Future<void> clearDiskCache() async {
    await _cacheManager.emptyCache();
  }

  /// Get cache statistics
  Future<Map<String, dynamic>> getCacheStats() async {
    return {
      'memory_cache_size': _memoryCache.length,
      'memory_cache_max_size': _maxMemoryCacheSize,
      'preload_operations': _preloadOperations.length,
    };
  }
}

/// Advanced image widget
class AdvancedImage extends StatefulWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;
  final Duration fadeInDuration;
  final Duration placeholderFadeInDuration;
  final bool enableMemoryCache;
  final bool enableDiskCache;
  final bool enablePreloading;
  final bool showLoadingIndicator;
  final Color? placeholderColor;
  final double? borderRadius;
  final VoidCallback? onLoad;
  final VoidCallback? onError;
  final VoidCallback? onPlaceholderTap;

  const AdvancedImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
    this.fadeInDuration = const Duration(milliseconds: 300),
    this.placeholderFadeInDuration = const Duration(milliseconds: 200),
    this.enableMemoryCache = true,
    this.enableDiskCache = true,
    this.enablePreloading = false,
    this.showLoadingIndicator = true,
    this.placeholderColor,
    this.borderRadius,
    this.onLoad,
    this.onError,
    this.onPlaceholderTap,
  });

  @override
  State<AdvancedImage> createState() => _AdvancedImageState();
}

class _AdvancedImageState extends State<AdvancedImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  bool _isLoading = true;
  bool _hasError = false;
  ImageInfo? _cachedImageInfo;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: widget.fadeInDuration,
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    if (widget.enablePreloading) {
      _preloadImage();
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _preloadImage() async {
    final imageLoader = AdvancedImageLoader();
    await imageLoader.preloadImage(widget.imageUrl);
  }

  void _onImageLoaded(ImageInfo imageInfo, bool synchronousCall) {
    if (widget.enableMemoryCache) {
      final imageLoader = AdvancedImageLoader();
      imageLoader.addToMemoryCache(widget.imageUrl, imageInfo);
    }

    setState(() {
      _isLoading = false;
      _hasError = false;
      _cachedImageInfo = imageInfo;
    });

    _fadeController.forward();
    widget.onLoad?.call();
  }

  void _onImageError(Object error, StackTrace? stackTrace) {
    setState(() {
      _isLoading = false;
      _hasError = true;
    });

    widget.onError?.call();
  }

  Widget _buildPlaceholder() {
    if (widget.placeholder != null) {
      return widget.placeholder!;
    }

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.placeholderColor ?? Colors.grey.shade300,
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 0),
      ),
      child: widget.showLoadingIndicator
          ? Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Colors.grey.shade600,
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildErrorWidget() {
    if (widget.errorWidget != null) {
      return widget.errorWidget!;
    }

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            color: Colors.grey.shade600,
            size: 48,
          ),
          const SizedBox(height: 8),
          Text(
            'Failed to load image',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    if (_hasError) {
      return _buildErrorWidget();
    }

    if (_isLoading) {
      return _buildPlaceholder();
    }

    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 0),
            child: CachedNetworkImage(
              imageUrl: widget.imageUrl,
              width: widget.width,
              height: widget.height,
              fit: widget.fit,
              memCacheWidth: widget.width?.toInt(),
              memCacheHeight: widget.height?.toInt(),
              cacheManager: widget.enableDiskCache
                  ? AdvancedImageLoader().cacheManager
                  : null,
              placeholder: (context, url) => _buildPlaceholder(),
              errorWidget: (context, url, error) => _buildErrorWidget(),
              imageBuilder: (context, imageProvider) {
                return Image(
                  image: imageProvider,
                  width: widget.width,
                  height: widget.height,
                  fit: widget.fit,
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isLoading && widget.onPlaceholderTap != null
          ? widget.onPlaceholderTap
          : null,
      child: _buildImage(),
    );
  }
}

/// Image gallery widget
class ImageGallery extends StatefulWidget {
  final List<String> imageUrls;
  final double height;
  final double viewportFraction;
  final bool enableZoom;
  final bool enableMemoryCache;
  final bool enablePreloading;
  final ValueChanged<int>? onPageChanged;
  final Widget? placeholder;
  final Widget? errorWidget;

  const ImageGallery({
    super.key,
    required this.imageUrls,
    this.height = 200,
    this.viewportFraction = 0.8,
    this.enableZoom = true,
    this.enableMemoryCache = true,
    this.enablePreloading = true,
    this.onPageChanged,
    this.placeholder,
    this.errorWidget,
  });

  @override
  State<ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<ImageGallery> {
  late PageController _pageController;
  int _currentPage = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: widget.viewportFraction,
    );
    _preloadImages();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _preloadImages() async {
    if (!widget.enablePreloading) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    final imageLoader = AdvancedImageLoader();
    
    // Preload first few images
    final preloadCount = math.min(3, widget.imageUrls.length);
    for (int i = 0; i < preloadCount; i++) {
      await imageLoader.preloadImage(widget.imageUrls[i]);
    }

    setState(() {
      _isLoading = false;
    });
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });

    // Preload next images
    if (widget.enablePreloading) {
      _preloadAdjacentImages(page);
    }

    widget.onPageChanged?.call(page);
  }

  void _preloadAdjacentImages(int currentPage) async {
    final imageLoader = AdvancedImageLoader();
    final preloadRadius = 2;

    for (int i = math.max(0, currentPage - preloadRadius);
         i <= math.min(widget.imageUrls.length - 1, currentPage + preloadRadius);
         i++) {
      if (i != currentPage) {
        await imageLoader.preloadImage(widget.imageUrls[i]);
      }
    }
  }

  Widget _buildImageItem(String imageUrl, int index) {
    return GestureDetector(
      onTap: widget.enableZoom
          ? () => _openImageViewer(imageUrl, index)
          : null,
      child: AdvancedImage(
        imageUrl: imageUrl,
        height: widget.height,
        fit: BoxFit.contain,
        placeholder: widget.placeholder,
        errorWidget: widget.errorWidget,
        enableMemoryCache: widget.enableMemoryCache,
        enablePreloading: false, // Already preloading manually
      ),
    );
  }

  void _openImageViewer(String imageUrl, int index) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return ImageViewerScreen(
            imageUrl: imageUrl,
            imageUrls: widget.imageUrls,
            initialIndex: index,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Container(
        height: widget.height,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: widget.imageUrls.length,
            itemBuilder: (context, index) {
              return _buildImageItem(widget.imageUrls[index], index);
            },
          ),
        ),
        if (widget.imageUrls.length > 1) ...[
          const SizedBox(height: 16),
          _buildPageIndicator(),
        ],
      ],
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        widget.imageUrls.length,
        (index) => Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: index == _currentPage
                ? Theme.of(context).primaryColor
                : Colors.grey.shade400,
          ),
        ),
      ),
    );
  }
}

/// Image viewer screen
class ImageViewerScreen extends StatefulWidget {
  final String imageUrl;
  final List<String> imageUrls;
  final int initialIndex;

  const ImageViewerScreen({
    super.key,
    required this.imageUrl,
    required this.imageUrls,
    required this.initialIndex,
  });

  @override
  State<ImageViewerScreen> createState() => _ImageViewerScreenState();
}

class _ImageViewerScreenState extends State<ImageViewerScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  double _scale = 1.0;
  double _previousScale = 1.0;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '${_currentPage + 1} / ${widget.imageUrls.length}',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        itemCount: widget.imageUrls.length,
        itemBuilder: (context, index) {
          return InteractiveViewer(
            panEnabled: true,
            boundaryMargin: const EdgeInsets.all(100),
            minScale: 0.5,
            maxScale: 3.0,
            child: Center(
              child: AdvancedImage(
                imageUrl: widget.imageUrls[index],
                fit: BoxFit.contain,
                enableMemoryCache: true,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Image cache management widget
class ImageCacheManager extends ConsumerWidget {
  const ImageCacheManager({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder<Map<String, dynamic>>(
      future: AdvancedImageLoader().getCacheStats(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const CircularProgressIndicator();
        }

        final stats = snapshot.data!;
        
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Image Cache Statistics',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                _buildStatRow('Memory Cache Size', '${stats['memory_cache_size']}'),
                _buildStatRow('Memory Cache Max Size', '${stats['memory_cache_max_size']}'),
                _buildStatRow('Preload Operations', '${stats['preload_operations']}'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        AdvancedImageLoader().clearMemoryCache();
                      },
                      child: const Text('Clear Memory Cache'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () async {
                        await AdvancedImageLoader().clearDiskCache();
                      },
                      child: const Text('Clear Disk Cache'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
