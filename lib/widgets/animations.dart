import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Modern animations and transitions library
/// 
/// This file provides various animation utilities and
/// pre-built animated widgets for modern UI

/// Fade transition with customizable duration and curve
class FadeTransition extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final bool enabled;
  final Duration? delay;
  final VoidCallback? onComplete;

  const FadeTransition({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
    this.enabled = true,
    this.delay,
    this.onComplete,
  });

  @override
  State<FadeTransition> createState() => _FadeTransitionState();
}

class _FadeTransitionState extends State<FadeTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    _controller.addStatusListener(_onAnimationStatusChanged);

    if (widget.delay != null) {
      _delayTimer = Timer(widget.delay!, () {
        if (mounted && widget.enabled) {
          _controller.forward();
        }
      });
    } else if (widget.enabled) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onAnimationStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onComplete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: widget.child,
        );
      },
    );
  }
}

/// Slide transition with customizable direction
class SlideTransition extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final SlideDirection direction;
  final bool enabled;
  final Duration? delay;
  final VoidCallback? onComplete;
  final Offset? begin;

  const SlideTransition({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeOutCubic,
    this.direction = SlideDirection.up,
    this.enabled = true,
    this.delay,
    this.onComplete,
    this.begin,
  });

  @override
  State<SlideTransition> createState() => _SlideTransitionState();
}

class _SlideTransitionState extends State<SlideTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    final beginOffset = widget.begin ?? _getDirectionOffset();
    _slideAnimation = Tween<Offset>(
      begin: beginOffset,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    _controller.addStatusListener(_onAnimationStatusChanged);

    if (widget.delay != null) {
      _delayTimer = Timer(widget.delay!, () {
        if (mounted && widget.enabled) {
          _controller.forward();
        }
      });
    } else if (widget.enabled) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Offset _getDirectionOffset() {
    switch (widget.direction) {
      case SlideDirection.up:
        return const Offset(0, 1);
      case SlideDirection.down:
        return const Offset(0, -1);
      case SlideDirection.left:
        return const Offset(1, 0);
      case SlideDirection.right:
        return const Offset(-1, 0);
    }
  }

  void _onAnimationStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onComplete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _slideAnimation,
      builder: (context, child) {
        return SlideTransition(
          position: _slideAnimation,
          child: widget.child,
        );
      },
    );
  }
}

/// Slide direction enum
enum SlideDirection {
  up,
  down,
  left,
  right,
}

/// Scale transition with customizable animation
class ScaleTransition extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final bool enabled;
  final Duration? delay;
  final VoidCallback? onComplete;
  final double? beginScale;
  final Alignment? alignment;

  const ScaleTransition({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.elasticOut,
    this.enabled = true,
    this.delay,
    this.onComplete,
    this.beginScale,
    this.alignment,
  });

  @override
  State<ScaleTransition> createState() => _ScaleTransitionState();
}

class _ScaleTransitionState extends State<ScaleTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: widget.beginScale ?? 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    _controller.addStatusListener(_onAnimationStatusChanged);

    if (widget.delay != null) {
      _delayTimer = Timer(widget.delay!, () {
        if (mounted && widget.enabled) {
          _controller.forward();
        }
      });
    } else if (widget.enabled) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onAnimationStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onComplete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          alignment: widget.alignment ?? Alignment.center,
          child: widget.child,
        );
      },
    );
  }
}

/// Staggered animation for multiple children
class StaggeredAnimation extends StatefulWidget {
  final List<Widget> children;
  final Duration duration;
  final Duration staggerDelay;
  final Curve curve;
  final StaggerDirection direction;
  final bool enabled;

  const StaggeredAnimation({
    super.key,
    required this.children,
    this.duration = const Duration(milliseconds: 300),
    this.staggerDelay = const Duration(milliseconds: 100),
    this.curve = Curves.easeOutCubic,
    this.direction = StaggerDirection.forward,
    this.enabled = true,
  });

  @override
  State<StaggeredAnimation> createState() => _StaggeredAnimationState();
}

class _StaggeredAnimationState extends State<StaggeredAnimation>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.children.length,
      (index) => AnimationController(
        duration: widget.duration,
        vsync: this,
      ),
    );

    _animations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: widget.curve,
      ));
    }).toList();

    if (widget.enabled) {
      _startStaggeredAnimation();
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _startStaggeredAnimation() {
    for (int i = 0; i < _controllers.length; i++) {
      final delay = widget.staggerDelay * i;
      
      Future.delayed(delay, () {
        if (mounted) {
          switch (widget.direction) {
            case StaggerDirection.forward:
              _controllers[i].forward();
              break;
            case StaggerDirection.reverse:
              _controllers[i].reverse();
              break;
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled || widget.children.isEmpty) {
      return Column(children: widget.children);
    }

    return AnimatedBuilder(
      animation: _animations.first,
      builder: (context, child) {
        return Column(
          children: List.generate(
            widget.children.length,
            (index) {
              return AnimatedBuilder(
                animation: _animations[index],
                builder: (context, child) {
                  return Opacity(
                    opacity: _animations[index].value,
                    child: widget.children[index],
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

/// Stagger direction enum
enum StaggerDirection {
  forward,
  reverse,
}

/// Parallax scrolling widget
class ParallaxWidget extends StatefulWidget {
  final Widget child;
  final double parallaxFactor;
  final ScrollController? scrollController;
  final Axis scrollDirection;

  const ParallaxWidget({
    super.key,
    required this.child,
    this.parallaxFactor = 0.5,
    this.scrollController,
    this.scrollDirection = Axis.vertical,
  });

  @override
  State<ParallaxWidget> createState() => _ParallaxWidgetState();
}

class _ParallaxWidgetState extends State<ParallaxWidget> {
  ScrollController? _scrollController;
  double _previousOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? PrimaryScrollController.of(context);
    _scrollController?.addListener(_onScroll);
  }

  @override
  void dispose() {
    if (widget.scrollController == null) {
      _scrollController?.removeListener(_onScroll);
    }
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController == null) return;

    final currentOffset = widget.scrollDirection == Axis.vertical
        ? _scrollController!.offset.dy
        : _scrollController!.offset.dx;

    setState(() {
      _previousOffset = currentOffset;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_scrollController == null) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _scrollController!,
      builder: (context, child) {
        final currentOffset = widget.scrollDirection == Axis.vertical
            ? _scrollController!.offset.dy
            : _scrollController!.offset.dx;

        final parallaxOffset = currentOffset * widget.parallaxFactor;

        return Transform.translate(
          offset: widget.scrollDirection == Axis.vertical
              ? Offset(0, -parallaxOffset)
              : Offset(-parallaxOffset, 0),
          child: widget.child,
        );
      },
    );
  }
}

/// Morphing animation between two widgets
class MorphAnimation extends StatefulWidget {
  final Widget child;
  final Widget? previousChild;
  final Duration duration;
  final Curve curve;
  final MorphShape shape;

  const MorphAnimation({
    super.key,
    required this.child,
    this.previousChild,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
    this.shape = MorphShape.rectangle,
  });

  @override
  State<MorphAnimation> createState() => _MorphAnimationState();
}

class _MorphAnimationState extends State<MorphAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Stack(
          children: [
            if (widget.previousChild != null)
              Opacity(
                opacity: 1.0 - _animation.value,
                child: _buildMorphedWidget(widget.previousChild!),
              ),
            Opacity(
              opacity: _animation.value,
              child: _buildMorphedWidget(widget.child),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMorphedWidget(Widget child) {
    switch (widget.shape) {
      case MorphShape.circle:
        return ClipOval(child: child);
      case MorphShape.rectangle:
        return ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: child,
        );
    }
  }
}

/// Morph shape enum
enum MorphShape {
  circle,
  rectangle,
}

/// Spring physics animation
class SpringAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double stiffness;
  final double damping;
  final VoidCallback? onComplete;

  const SpringAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 800),
    this.stiffness = 100.0,
    this.damping = 10.0,
    this.onComplete,
  });

  @override
  State<SpringAnimation> createState() => _SpringAnimationState();
}

class _SpringAnimationState extends State<SpringAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    final simulation = SpringSimulation(
      widget.damping,
      0.0,
      1.0,
      widget.stiffness,
    );

    _animation = _controller.drive(simulation);
    _controller.addStatusListener(_onAnimationStatusChanged);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onAnimationStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onComplete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: 0.8 + (_animation.value * 0.2),
          child: widget.child,
        );
      },
    );
  }
}

/// Bounce animation widget
class BounceAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final int bounceCount;
  final VoidCallback? onComplete;

  const BounceAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1000),
    this.bounceCount = 3,
    this.onComplete,
  });

  @override
  State<BounceAnimation> createState() => _BounceAnimationState();
}

class _BounceAnimationState extends State<BounceAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _bounceAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: _createBounceCurve(),
    ));

    _controller.addStatusListener(_onAnimationStatusChanged);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Curve _createBounceCurve() {
    final intervals = <Interval>[];
    final segmentDuration = 1.0 / (widget.bounceCount * 2);

    for (int i = 0; i < widget.bounceCount; i++) {
      final start = i * 2 * segmentDuration;
      final end = (i * 2 + 1) * segmentDuration;
      intervals.add(Interval(start, end, curve: Curves.easeOut));
      
      if (i < widget.bounceCount - 1) {
        final bounceEnd = (i * 2 + 2) * segmentDuration;
        intervals.add(Interval(end, bounceEnd, curve: Curves.easeIn));
      }
    }

    return Curves.ease;
  }

  void _onAnimationStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onComplete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _bounceAnimation,
      builder: (context, child) {
        final scale = 1.0 + (math.sin(_bounceAnimation.value * math.pi * 2) * 0.1);
        final translateY = -math.abs(math.sin(_bounceAnimation.value * math.pi * 2)) * 20;
        
        return Transform.translate(
          offset: Offset(0, translateY),
          child: Transform.scale(
            scale: scale,
            child: widget.child,
          ),
        );
      },
    );
  }
}

/// Shake animation for error states
class ShakeAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final int shakeCount;
  final double shakeDistance;
  final VoidCallback? onComplete;

  const ShakeAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 500),
    this.shakeCount = 3,
    this.shakeDistance = 10.0,
    this.onComplete,
  });

  @override
  State<ShakeAnimation> createState() => _ShakeAnimationState();
}

class _ShakeAnimationState extends State<ShakeAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _shakeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _controller.addStatusListener(_onAnimationStatusChanged);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onAnimationStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onComplete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shakeAnimation,
      builder: (context, child) {
        final offsetX = math.sin(_shakeAnimation.value * math.pi * 2 * widget.shakeCount) * widget.shakeDistance;
        
        return Transform.translate(
          offset: Offset(offsetX, 0),
          child: widget.child,
        );
      },
    );
  }
}

/// Utility class for common animations
class AnimationUtils {
  /// Create a fade transition
  static Widget fade({
    required Widget child,
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeInOut,
    bool enabled = true,
  }) {
    return FadeTransition(
      child: child,
      duration: duration,
      curve: curve,
      enabled: enabled,
    );
  }

  /// Create a slide transition
  static Widget slide({
    required Widget child,
    SlideDirection direction = SlideDirection.up,
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.easeOutCubic,
    bool enabled = true,
  }) {
    return SlideTransition(
      child: child,
      direction: direction,
      duration: duration,
      curve: curve,
      enabled: enabled,
    );
  }

  /// Create a scale transition
  static Widget scale({
    required Widget child,
    Duration duration = const Duration(milliseconds: 300),
    Curve curve = Curves.elasticOut,
    bool enabled = true,
  }) {
    return ScaleTransition(
      child: child,
      duration: duration,
      curve: curve,
      enabled: enabled,
    );
  }

  /// Create a staggered animation
  static Widget staggered({
    required List<Widget> children,
    Duration duration = const Duration(milliseconds: 300),
    Duration staggerDelay = const Duration(milliseconds: 100),
    StaggerDirection direction = StaggerDirection.forward,
    bool enabled = true,
  }) {
    return StaggeredAnimation(
      children: children,
      duration: duration,
      staggerDelay: staggerDelay,
      direction: direction,
      enabled: enabled,
    );
  }
}
