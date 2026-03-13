import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Modern refresh indicator with smooth animations
/// 
/// This widget provides a customizable pull-to-refresh experience
/// with various animation styles and visual feedback
class ModernRefreshIndicator extends StatefulWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final RefreshIndicatorStyle style;
  final Color? color;
  final Color? backgroundColor;
  final double displacement;
  final bool edgeOffset;
  final double refreshThreshold;
  final Duration animationDuration;

  const ModernRefreshIndicator({
    super.key,
    required this.child,
    required this.onRefresh,
    this.style = RefreshIndicatorStyle.material,
    this.color,
    this.backgroundColor,
    this.displacement = 40.0,
    this.edgeOffset = true,
    this.refreshThreshold = 0.8,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  State<ModernRefreshIndicator> createState() => _ModernRefreshIndicatorState();
}

class _ModernRefreshIndicatorState extends State<ModernRefreshIndicator>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _rotationController;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;
  
  bool _isRefreshing = false;
  double _dragOffset = 0.0;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    
    _rotationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _rotationController,
      curve: Curves.linear,
    ));
    
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));
    
    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;
    
    setState(() {
      _isRefreshing = true;
    });
    
    // Show refresh animation
    _animationController.forward();
    _rotationController.repeat();
    
    try {
      await widget.onRefresh();
    } catch (e) {
      // Handle error
    } finally {
      // Stop animations
      _rotationController.stop();
      _rotationController.reset();
      await _animationController.reverse();
      
      setState(() {
        _isRefreshing = false;
        _dragOffset = 0.0;
      });
    }
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    if (!_isRefreshing) {
      setState(() {
        _dragOffset = math.max(0.0, _dragOffset + details.delta.dy);
      });
    }
  }

  void _handlePanEnd(DragEndDetails details) {
    if (!_isRefreshing && _dragOffset > widget.refreshThreshold * widget.displacement) {
      _handleRefresh();
    } else {
      setState(() {
        _dragOffset = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: _handlePanUpdate,
      onPanEnd: _handlePanEnd,
      child: Stack(
        children: [
          widget.child,
          if (_dragOffset > 0 || _isRefreshing)
            Positioned(
              top: -widget.displacement + (_dragOffset > widget.displacement 
                  ? widget.displacement 
                  : _dragOffset),
              left: 0,
              right: 0,
              height: widget.displacement * 2,
              child: _buildRefreshIndicator(),
            ),
        ],
      ),
    );
  }

  Widget _buildRefreshIndicator() {
    switch (widget.style) {
      case RefreshIndicatorStyle.material:
        return _buildMaterialIndicator();
      case RefreshIndicatorStyle.cupertino:
        return _buildCupertinoIndicator();
      case RefreshIndicatorStyle.waterDrop:
        return _buildWaterDropIndicator();
      case RefreshIndicatorStyle.arrows:
        return _buildArrowsIndicator();
    }
  }

  Widget _buildMaterialIndicator() {
    return Center(
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _opacityAnimation.value,
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.0,
                  valueColor: AlwaysStoppedAnimation(
                    widget.color ?? Theme.of(context).primaryColor,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCupertinoIndicator() {
    return Center(
      child: AnimatedBuilder(
        animation: _rotationAnimation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _rotationAnimation.value,
            child: Icon(
              Icons.refresh,
              size: 24,
              color: widget.color ?? Theme.of(context).primaryColor,
            ),
          );
        },
      ),
    );
  }

  Widget _buildWaterDropIndicator() {
    return Center(
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (widget.color ?? Theme.of(context).primaryColor).withOpacity(
                _opacityAnimation.value * 0.3,
              ),
              border: Border.all(
                color: (widget.color ?? Theme.of(context).primaryColor).withOpacity(
                  _opacityAnimation.value,
                ),
                width: 2,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.water_drop,
                size: 20,
                color: (widget.color ?? Theme.of(context).primaryColor).withOpacity(
                  _opacityAnimation.value,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildArrowsIndicator() {
    return Center(
      child: AnimatedBuilder(
        animation: _rotationAnimation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _rotationAnimation.value * (_isRefreshing ? 1 : 0.5),
            child: Icon(
              Icons.keyboard_arrow_down,
              size: 24,
              color: widget.color ?? Theme.of(context).primaryColor,
            ),
          );
        },
      ),
    );
  }
}

/// Refresh indicator styles
enum RefreshIndicatorStyle {
  material,
  cupertino,
  waterDrop,
  arrows,
}

/// Smart refresh indicator that automatically adapts to platform
class SmartRefreshIndicator extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final Color? color;
  final Color? backgroundColor;

  const SmartRefreshIndicator({
    super.key,
    required this.child,
    required this.onRefresh,
    this.color,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final isIOS = Theme.of(context).platform == TargetPlatform.iOS;
    
    return ModernRefreshIndicator(
      onRefresh: onRefresh,
      style: isIOS ? RefreshIndicatorStyle.cupertino : RefreshIndicatorStyle.material,
      color: color,
      backgroundColor: backgroundColor,
      child: child,
    );
  }
}

/// Refresh indicator with custom widget
class CustomRefreshIndicator extends StatefulWidget {
  final Widget child;
  final Future<void> Function() onRefresh;
  final Widget Function(double progress, bool isRefreshing) indicatorBuilder;
  final double displacement;
  final double refreshThreshold;

  const CustomRefreshIndicator({
    super.key,
    required this.child,
    required this.onRefresh,
    required this.indicatorBuilder,
    this.displacement = 40.0,
    this.refreshThreshold = 0.8,
  });

  @override
  State<CustomRefreshIndicator> createState() => _CustomRefreshIndicatorState();
}

class _CustomRefreshIndicatorState extends State<CustomRefreshIndicator> {
  bool _isRefreshing = false;
  double _dragOffset = 0.0;

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;
    
    setState(() {
      _isRefreshing = true;
    });
    
    try {
      await widget.onRefresh();
    } finally {
      setState(() {
        _isRefreshing = false;
        _dragOffset = 0.0;
      });
    }
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    if (!_isRefreshing) {
      setState(() {
        _dragOffset = math.max(0.0, _dragOffset + details.delta.dy);
      });
    }
  }

  void _handlePanEnd(DragEndDetails details) {
    if (!_isRefreshing && _dragOffset > widget.refreshThreshold * widget.displacement) {
      _handleRefresh();
    } else {
      setState(() {
        _dragOffset = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_dragOffset / widget.displacement).clamp(0.0, 1.0);
    
    return GestureDetector(
      onPanUpdate: _handlePanUpdate,
      onPanEnd: _handlePanEnd,
      child: Stack(
        children: [
          widget.child,
          if (_dragOffset > 0 || _isRefreshing)
            Positioned(
              top: -widget.displacement + (_dragOffset > widget.displacement 
                  ? widget.displacement 
                  : _dragOffset),
              left: 0,
              right: 0,
              height: widget.displacement * 2,
              child: Center(
                child: widget.indicatorBuilder(progress, _isRefreshing),
              ),
            ),
        ],
      ),
    );
  }
}
