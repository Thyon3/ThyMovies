import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Gesture-based navigation system
/// 
/// This widget provides swipe navigation between screens
/// with customizable gestures and animations
class GestureNavigation extends StatefulWidget {
  final Widget child;
  final List<Widget> pages;
  final int currentIndex;
  final ValueChanged<int>? onPageChanged;
  final bool enableSwipeNavigation;
  final SwipeDirection swipeDirection;
  final Duration animationDuration;
  final Curve animationCurve;
  final double swipeThreshold;
  final bool enableVerticalSwipe;
  final bool enableHorizontalSwipe;

  const GestureNavigation({
    super.key,
    required this.child,
    this.pages = const [],
    this.currentIndex = 0,
    this.onPageChanged,
    this.enableSwipeNavigation = true,
    this.swipeDirection = SwipeDirection.horizontal,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOutCubic,
    this.swipeThreshold = 100.0,
    this.enableVerticalSwipe = false,
    this.enableHorizontalSwipe = true,
  });

  @override
  State<GestureNavigation> createState() => _GestureNavigationState();
}

class _GestureNavigationState extends State<GestureNavigation>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  double _dragStartX = 0.0;
  double _dragStartY = 0.0;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex;
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handlePanStart(DragStartDetails details) {
    if (!widget.enableSwipeNavigation) return;
    
    _dragStartX = details.globalPosition.dx;
    _dragStartY = details.globalPosition.dy;
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    if (!widget.enableSwipeNavigation) return;
  }

  void _handlePanEnd(DragEndDetails details) {
    if (!widget.enableSwipeNavigation) return;

    final dragEndX = details.globalPosition.dx;
    final dragEndY = details.globalPosition.dy;
    final deltaX = dragEndX - _dragStartX;
    final deltaY = dragEndY - _dragStartY;

    if (widget.enableHorizontalSwipe && deltaX.abs() > widget.swipeThreshold) {
      if (deltaX > 0 && _currentIndex > 0) {
        _navigateToPage(_currentIndex - 1);
      } else if (deltaX < 0 && _currentIndex < widget.pages.length - 1) {
        _navigateToPage(_currentIndex + 1);
      }
    }

    if (widget.enableVerticalSwipe && deltaY.abs() > widget.swipeThreshold) {
      if (deltaY > 0 && _currentIndex > 0) {
        _navigateToPage(_currentIndex - 1);
      } else if (deltaY < 0 && _currentIndex < widget.pages.length - 1) {
        _navigateToPage(_currentIndex + 1);
      }
    }
  }

  void _navigateToPage(int index) {
    if (index == _currentIndex || index < 0 || index >= widget.pages.length) {
      return;
    }

    final direction = index > _currentIndex ? -1.0 : 1.0;
    final offset = widget.swipeDirection == SwipeDirection.horizontal
        ? Offset(direction, 0)
        : Offset(0, direction);

    setState(() {
      _currentIndex = index;
    });

    _slideAnimation = Tween<Offset>(
      begin: offset,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));

    _animationController.forward(from: 0.0);
    widget.onPageChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.pages.isEmpty) {
      return widget.child;
    }

    return GestureDetector(
      onPanStart: _handlePanStart,
      onPanUpdate: _handlePanUpdate,
      onPanEnd: _handlePanEnd,
      child: AnimatedBuilder(
        animation: _slideAnimation,
        builder: (context, child) {
          return SlideTransition(
            position: _slideAnimation,
            child: IndexedStack(
              index: _currentIndex,
              children: widget.pages,
            ),
          );
        },
      ),
    );
  }
}

/// Swipe direction enum
enum SwipeDirection {
  horizontal,
  vertical,
}

/// Swipe to dismiss widget
class SwipeToDismiss extends StatefulWidget {
  final Widget child;
  final VoidCallback? onDismissed;
  final DismissDirection dismissDirection;
  final Duration animationDuration;
  final Curve animationCurve;
  final double dismissThreshold;
  final Color? background;
  final Widget? secondaryBackground;
  final Widget? icon;

  const SwipeToDismiss({
    super.key,
    required this.child,
    this.onDismissed,
    this.dismissDirection = DismissDirection.horizontal,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOutCubic,
    this.dismissThreshold = 0.7,
    this.background,
    this.secondaryBackground,
    this.icon,
  });

  @override
  State<SwipeToDismiss> createState() => _SwipeToDismissState();
}

class _SwipeToDismissState extends State<SwipeToDismiss>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(1.0, 0.0),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    if (_isDismissing) return;

    final delta = details.primaryDelta ?? 0.0;
    final threshold = MediaQuery.of(context).size.width * widget.dismissThreshold;

    if (delta.abs() > threshold) {
      _dismiss();
    }
  }

  void _dismiss() {
    if (_isDismissing) return;

    setState(() {
      _isDismissing = true;
    });

    _animationController.forward().then((_) {
      widget.onDismissed?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isDismissing) {
      return AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: widget.child,
            ),
          );
        },
      );
    }

    return Dismissible(
      key: UniqueKey(),
      direction: widget.dismissDirection,
      onDismissed: (direction) {
        widget.onDismissed?.call();
      },
      background: widget.background ??
          Container(
            color: Colors.red,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 20),
            child: widget.icon ?? const Icon(Icons.delete, color: Colors.white),
          ),
      secondaryBackground: widget.secondaryBackground,
      child: widget.child,
    );
  }
}

/// Gesture detector with enhanced features
class EnhancedGestureDetector extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final VoidCallback? onLongPress;
  final GestureTapDownCallback? onTapDown;
  final GestureTapUpCallback? onTapUp;
  final GestureTapCancelCallback? onTapCancel;
  final ValueChanged<Offset>? onPanStart;
  final ValueChanged<Offset>? onPanUpdate;
  final VoidCallback? onPanEnd;
  final ValueChanged<ScaleUpdateDetails>? onScaleStart;
  final ValueChanged<ScaleUpdateDetails>? onScaleUpdate;
  final VoidCallback? onScaleEnd;
  final bool enableHapticFeedback;
  final HapticType? hapticType;
  final Duration longPressDuration;
  final double doubleTapTimeout;
  final bool enableScale;
  final bool enablePan;
  final bool enableTap;

  const EnhancedGestureDetector({
    super.key,
    required this.child,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onTapDown,
    this.onTapUp,
    this.onTapCancel,
    this.onPanStart,
    this.onPanUpdate,
    this.onPanEnd,
    this.onScaleStart,
    this.onScaleUpdate,
    this.onScaleEnd,
    this.enableHapticFeedback = true,
    this.hapticType,
    this.longPressDuration = const Duration(milliseconds: 500),
    this.doubleTapTimeout = 300.0,
    this.enableScale = false,
    this.enablePan = true,
    this.enableTap = true,
  });

  @override
  State<EnhancedGestureDetector> createState() => _EnhancedGestureDetectorState();
}

class _EnhancedGestureDetectorState extends State<EnhancedGestureDetector>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  DateTime? _lastTapTime;
  int _tapCount = 0;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (!widget.enableTap) return;

    final now = DateTime.now();
    if (_lastTapTime != null &&
        now.difference(_lastTapTime!).inMilliseconds < widget.doubleTapTimeout) {
      _tapCount++;
      if (_tapCount == 2) {
        _handleDoubleTap();
        _tapCount = 0;
      }
    } else {
      _tapCount = 1;
    }
    _lastTapTime = now;

    if (widget.enableHapticFeedback) {
      _provideHapticFeedback();
    }

    widget.onTap?.call();
  }

  void _handleDoubleTap() {
    if (widget.enableHapticFeedback) {
      _provideHapticFeedback();
    }
    widget.onDoubleTap?.call();
  }

  void _handleLongPress() {
    if (widget.enableHapticFeedback) {
      _provideHapticFeedback();
    }
    widget.onLongPress?.call();
  }

  void _handleTapDown(TapDownDetails details) {
    _scaleController.forward();
    widget.onTapDown?.call(details);
  }

  void _handleTapUp(TapUpDetails details) {
    _scaleController.reverse();
    widget.onTapUp?.call(details);
  }

  void _handleTapCancel() {
    _scaleController.reverse();
    widget.onTapCancel?.call();
  }

  void _provideHapticFeedback() {
    // This would use the haptic feedback service
    // For now, we'll just call a placeholder
    // HapticFeedbackService().lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTap: _handleTap,
            onTapDown: _handleTapDown,
            onTapUp: _handleTapUp,
            onTapCancel: _handleTapCancel,
            onLongPress: _handleLongPress,
            onPanStart: widget.enablePan ? (details) {
              widget.onPanStart?.call(details.globalPosition);
            } : null,
            onPanUpdate: widget.enablePan ? (details) {
              widget.onPanUpdate?.call(details.globalPosition);
            } : null,
            onPanEnd: widget.enablePan ? (_) {
              widget.onPanEnd?.call();
            } : null,
            onScaleStart: widget.enableScale ? (details) {
              widget.onScaleStart?.call(details);
            } : null,
            onScaleUpdate: widget.enableScale ? (details) {
              widget.onScaleUpdate?.call(details);
            } : null,
            onScaleEnd: widget.enableScale ? (_) {
              widget.onScaleEnd?.call();
            } : null,
            child: widget.child,
          ),
        );
      },
    );
  }
}

/// Pull to refresh with gesture support
class GesturePullToRefresh extends StatefulWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final double refreshThreshold;
  final Widget? refreshIndicator;
  final Duration animationDuration;
  final Curve animationCurve;

  const GesturePullToRefresh({
    super.key,
    required this.child,
    required this.onRefresh,
    this.refreshThreshold = 100.0,
    this.refreshIndicator,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOutCubic,
  });

  @override
  State<GesturePullToRefresh> createState() => _GesturePullToRefreshState();
}

class _GesturePullToRefreshState extends State<GesturePullToRefresh>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;
  bool _isRefreshing = false;
  double _pullDistance = 0.0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;

    setState(() {
      _isRefreshing = true;
    });

    await _animationController.forward();
    await widget.onRefresh();
    await _animationController.reverse();

    setState(() {
      _isRefreshing = false;
      _pullDistance = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: widget.child,
    );
  }
}

/// Gesture navigation provider for state management
class GestureNavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;
  List<Widget> _pages = [];
  bool _gestureEnabled = true;

  int get currentIndex => _currentIndex;
  List<Widget> get pages => _pages;
  bool get gestureEnabled => _gestureEnabled;

  void setPages(List<Widget> pages) {
    _pages = pages;
    notifyListeners();
  }

  void navigateToPage(int index) {
    if (index >= 0 && index < _pages.length) {
      _currentIndex = index;
      notifyListeners();
    }
  }

  void next() {
    if (_currentIndex < _pages.length - 1) {
      _currentIndex++;
      notifyListeners();
    }
  }

  void previous() {
    if (_currentIndex > 0) {
      _currentIndex--;
      notifyListeners();
    }
  }

  void setGestureEnabled(bool enabled) {
    _gestureEnabled = enabled;
    notifyListeners();
  }
}

/// Provider for gesture navigation
final gestureNavigationProvider = ChangeNotifierProvider<GestureNavigationProvider>(
  (ref) => GestureNavigationProvider(),
);

/// Haptic type enum (imported from haptic feedback)
enum HapticType {
  tap,
  longPress,
  success,
  error,
  warning,
  navigation,
  selection,
  notification,
}
