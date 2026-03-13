import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Infinite scroll list with optimized performance
/// 
/// This widget provides efficient infinite scrolling with:
/// - Lazy loading of items
/// - Performance optimizations
/// - Smooth loading indicators
/// - Error handling and retry mechanisms
class InfiniteScrollList<T> extends StatefulWidget {
  final List<T> items;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback? onLoadMore;
  final VoidCallback? onRetry;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget Function(BuildContext context)? loadingIndicatorBuilder;
  final Widget Function(BuildContext context, String error)? errorBuilder;
  final Widget Function(BuildContext context)? emptyBuilder;
  final ScrollController? scrollController;
  final EdgeInsets? padding;
  final SliverGridDelegate? gridDelegate;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final double? itemExtent;
  final double? loadMoreTriggerOffset;
  final Duration debounceDuration;
  final bool enableRefresh;
  final Future<void> Function()? onRefresh;

  const InfiniteScrollList({
    super.key,
    required this.items,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    this.onLoadMore,
    this.onRetry,
    required this.itemBuilder,
    this.loadingIndicatorBuilder,
    this.errorBuilder,
    this.emptyBuilder,
    this.scrollController,
    this.padding,
    this.gridDelegate,
    this.shrinkWrap = false,
    this.physics,
    this.itemExtent,
    this.loadMoreTriggerOffset = 200.0,
    this.debounceDuration = const Duration(milliseconds: 100),
    this.enableRefresh = false,
    this.onRefresh,
  });

  @override
  State<InfiniteScrollList<T>> createState() => _InfiniteScrollListState<T>();
}

class _InfiniteScrollListState<T> extends State<InfiniteScrollList<T>> {
  late ScrollController _scrollController;
  Timer? _debounceTimer;
  bool _hasTriggeredLoadMore = false;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    if (widget.scrollController == null) {
      _scrollController.dispose();
    }
    super.dispose();
  }

  void _onScroll() {
    if (!widget.scrollController!.hasClients) return;

    final position = _scrollController.position;
    final maxScroll = position.maxScrollExtent;
    final currentScroll = position.pixels;
    final delta = maxScroll - currentScroll;

    // Trigger load more when approaching the end
    if (delta <= widget.loadMoreTriggerOffset! && 
        !widget.isLoading && 
        !widget.hasError &&
        widget.onLoadMore != null &&
        !_hasTriggeredLoadMore) {
      
      _debounceTimer?.cancel();
      _debounceTimer = Timer(widget.debounceDuration, () {
        if (mounted) {
          setState(() {
            _hasTriggeredLoadMore = true;
          });
          widget.onLoadMore!();
          
          // Reset flag after loading completes
          Future.delayed(const Duration(seconds: 1), () {
            if (mounted) {
              setState(() {
                _hasTriggeredLoadMore = false;
              });
            }
          });
        }
      });
    }
  }

  Widget _buildLoadingIndicator() {
    if (widget.loadingIndicatorBuilder != null) {
      return widget.loadingIndicatorBuilder!(context);
    }
    
    return Container(
      padding: const EdgeInsets.all(16.0),
      alignment: Alignment.center,
      child: const CircularProgressIndicator(),
    );
  }

  Widget _buildErrorWidget(String error) {
    if (widget.errorBuilder != null) {
      return widget.errorBuilder!(context, error);
    }
    
    return Container(
      padding: const EdgeInsets.all(16.0),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Something went wrong',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          if (widget.onRetry != null)
            ElevatedButton(
              onPressed: widget.onRetry,
              child: const Text('Retry'),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyWidget() {
    if (widget.emptyBuilder != null) {
      return widget.emptyBuilder!(context);
    }
    
    return Container(
      padding: const EdgeInsets.all(16.0),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 64,
            color: Theme.of(context).disabledColor,
          ),
          const SizedBox(height: 16),
          Text(
            'No items found',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (widget.items.isEmpty && !widget.isLoading) {
      return _buildEmptyWidget();
    }

    if (widget.gridDelegate != null) {
      return GridView.builder(
        controller: _scrollController,
        padding: widget.padding,
        shrinkWrap: widget.shrinkWrap,
        physics: widget.physics,
        gridDelegate: widget.gridDelegate!,
        itemCount: widget.items.length + (widget.isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == widget.items.length && widget.isLoading) {
            return _buildLoadingIndicator();
          }
          return widget.itemBuilder(context, widget.items[index], index);
        },
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: widget.padding,
      shrinkWrap: widget.shrinkWrap,
      physics: widget.physics,
      itemExtent: widget.itemExtent,
      itemCount: widget.items.length + (widget.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == widget.items.length && widget.isLoading) {
          return _buildLoadingIndicator();
        }
        return widget.itemBuilder(context, widget.items[index], index);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.hasError && widget.items.isEmpty) {
      return _buildErrorWidget(widget.errorMessage ?? 'Unknown error');
    }

    if (widget.enableRefresh && widget.onRefresh != null) {
      return RefreshIndicator(
        onRefresh: widget.onRefresh,
        child: _buildContent(),
      );
    }

    return _buildContent();
  }
}

/// Optimized infinite scroll list with performance improvements
class OptimizedInfiniteScrollList<T> extends StatefulWidget {
  final List<T> items;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback? onLoadMore;
  final VoidCallback? onRetry;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget Function(BuildContext context)? loadingIndicatorBuilder;
  final Widget Function(BuildContext context, String error)? errorBuilder;
  final Widget Function(BuildContext context)? emptyBuilder;
  final ScrollController? scrollController;
  final EdgeInsets? padding;
  final SliverGridDelegate? gridDelegate;
  final bool shrinkWrap;
  final ScrollPhysics? physics;
  final double? itemExtent;
  final int? cacheExtent;
  final bool enablePerformanceOptimizations;

  const OptimizedInfiniteScrollList({
    super.key,
    required this.items,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    this.onLoadMore,
    this.onRetry,
    required this.itemBuilder,
    this.loadingIndicatorBuilder,
    this.errorBuilder,
    this.emptyBuilder,
    this.scrollController,
    this.padding,
    this.gridDelegate,
    this.shrinkWrap = false,
    this.physics,
    this.itemExtent,
    this.cacheExtent,
    this.enablePerformanceOptimizations = true,
  });

  @override
  State<OptimizedInfiniteScrollList<T>> createState() => _OptimizedInfiniteScrollListState<T>();
}

class _OptimizedInfiniteScrollListState<T> extends State<OptimizedInfiniteScrollList<T>> 
    with AutomaticKeepAliveClientMixin {
  
  @override
  bool get wantKeepAlive => widget.enablePerformanceOptimizations;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    
    return InfiniteScrollList<T>(
      items: widget.items,
      isLoading: widget.isLoading,
      hasError: widget.hasError,
      errorMessage: widget.errorMessage,
      onLoadMore: widget.onLoadMore,
      onRetry: widget.onRetry,
      itemBuilder: widget.itemBuilder,
      loadingIndicatorBuilder: widget.loadingIndicatorBuilder,
      errorBuilder: widget.errorBuilder,
      emptyBuilder: widget.emptyBuilder,
      scrollController: widget.scrollController,
      padding: widget.padding,
      gridDelegate: widget.gridDelegate,
      shrinkWrap: widget.shrinkWrap,
      physics: widget.physics ?? (widget.enablePerformanceOptimizations 
          ? const ClampingScrollPhysics() 
          : null),
      itemExtent: widget.itemExtent,
      loadMoreTriggerOffset: widget.enablePerformanceOptimizations ? 300.0 : 200.0,
      debounceDuration: widget.enablePerformanceOptimizations 
          ? const Duration(milliseconds: 50) 
          : const Duration(milliseconds: 100),
    );
  }
}

/// Infinite scroll list with sliver for custom scroll views
class InfiniteScrollSliver<T> extends StatelessWidget {
  final List<T> items;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback? onLoadMore;
  final VoidCallback? onRetry;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget Function(BuildContext context)? loadingIndicatorBuilder;
  final Widget Function(BuildContext context, String error)? errorBuilder;
  final Widget Function(BuildContext context)? emptyBuilder;
  final double? itemExtent;
  final bool enableRefresh;
  final Future<void> Function()? onRefresh;

  const InfiniteScrollSliver({
    super.key,
    required this.items,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    this.onLoadMore,
    this.onRetry,
    required this.itemBuilder,
    this.loadingIndicatorBuilder,
    this.errorBuilder,
    this.emptyBuilder,
    this.itemExtent,
    this.enableRefresh = false,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (widget.hasError && widget.items.isEmpty) {
      return SliverToBoxAdapter(
        child: _buildErrorWidget(widget.errorMessage ?? 'Unknown error'),
      );
    }

    if (widget.items.isEmpty && !widget.isLoading) {
      return SliverToBoxAdapter(
        child: _buildEmptyWidget(),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == widget.items.length && widget.isLoading) {
            return _buildLoadingIndicator();
          }
          return widget.itemBuilder(context, widget.items[index], index);
        },
        childCount: widget.items.length + (widget.isLoading ? 1 : 0),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    if (widget.loadingIndicatorBuilder != null) {
      return widget.loadingIndicatorBuilder!(context);
    }
    
    return Container(
      padding: const EdgeInsets.all(16.0),
      alignment: Alignment.center,
      child: const CircularProgressIndicator(),
    );
  }

  Widget _buildErrorWidget(String error) {
    if (widget.errorBuilder != null) {
      return widget.errorBuilder!(context, error);
    }
    
    return Container(
      padding: const EdgeInsets.all(16.0),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Something went wrong',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            error,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          if (widget.onRetry != null)
            ElevatedButton(
              onPressed: widget.onRetry,
              child: const Text('Retry'),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyWidget() {
    if (widget.emptyBuilder != null) {
      return widget.emptyBuilder!(context);
    }
    
    return Container(
      padding: const EdgeInsets.all(16.0),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 64,
            color: Theme.of(context).disabledColor,
          ),
          const SizedBox(height: 16),
          Text(
            'No items found',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
