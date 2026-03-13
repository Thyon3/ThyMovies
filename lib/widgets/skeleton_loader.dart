import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Modern skeleton loader with various animation styles
/// 
/// This widget provides skeleton screens that mimic the layout
/// of actual content while loading, improving perceived performance
class SkeletonLoader extends StatefulWidget {
  final Widget child;
  final bool isLoading;
  final SkeletonThemeData? theme;
  final Duration duration;
  final SkeletonAnimationType animationType;

  const SkeletonLoader({
    super.key,
    required this.child,
    this.isLoading = true,
    this.theme,
    this.duration = const Duration(milliseconds: 1500),
    this.animationType = SkeletonAnimationType.shimmer,
  });

  @override
  State<SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<SkeletonLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _shimmerAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    _shimmerAnimation = Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 0.4,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    if (widget.isLoading) {
      _animationController.repeat();
    }
  }

  @override
  void didUpdateWidget(SkeletonLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLoading != oldWidget.isLoading) {
      if (widget.isLoading) {
        _animationController.repeat();
      } else {
        _animationController.stop();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) {
      return widget.child;
    }

    final theme = widget.theme ?? SkeletonThemeData.of(context);

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return _SkeletonPaint(
          theme: theme,
          animation: _getAnimation(),
          animationType: widget.animationType,
          child: widget.child,
        );
      },
    );
  }

  Animation<double> _getAnimation() {
    switch (widget.animationType) {
      case SkeletonAnimationType.shimmer:
        return _shimmerAnimation;
      case SkeletonAnimationType.pulse:
        return _pulseAnimation;
      case SkeletonAnimationType.chameleon:
        return _shimmerAnimation;
    }
  }
}

/// Custom paint for skeleton effect
class _SkeletonPaint extends StatelessWidget {
  final SkeletonThemeData theme;
  final Animation<double> animation;
  final SkeletonAnimationType animationType;
  final Widget child;

  const _SkeletonPaint({
    required this.theme,
    required this.animation,
    required this.animationType,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) {
        return _createShader(bounds, animation.value);
      },
      child: child,
    );
  }

  Shader _createShader(Rect bounds, double value) {
    switch (animationType) {
      case SkeletonAnimationType.shimmer:
        return LinearGradient(
          begin: Alignment(-1.0 + value, 0.0),
          end: Alignment(1.0 + value, 0.0),
          colors: [
            theme.baseColor,
            theme.highlightColor,
            theme.baseColor,
          ],
          stops: const [0.0, 0.5, 1.0],
        ).createShader(bounds);
      case SkeletonAnimationType.pulse:
        return LinearGradient(
          colors: [
            theme.baseColor,
            theme.baseColor.withOpacity(value),
          ],
        ).createShader(bounds);
      case SkeletonAnimationType.chameleon:
        return LinearGradient(
          begin: Alignment(-1.0 + value, 0.0),
          end: Alignment(1.0 + value, 0.0),
          colors: [
            theme.baseColor,
            theme.highlightColor,
            theme.secondaryHighlightColor,
            theme.baseColor,
          ],
          stops: const [0.0, 0.33, 0.66, 1.0],
        ).createShader(bounds);
    }
  }
}

/// Skeleton theme data
class SkeletonThemeData {
  final Color baseColor;
  final Color highlightColor;
  final Color secondaryHighlightColor;
  final BorderRadius borderRadius;

  const SkeletonThemeData({
    this.baseColor = const Color(0xFFE0E0E0),
    this.highlightColor = const Color(0xFFF5F5F5),
    this.secondaryHighlightColor = const Color(0xFFEEEEEE),
    this.borderRadius = const BorderRadius.all(Radius.circular(4)),
  });

  factory SkeletonThemeData.dark({
    Color baseColor = const Color(0xFF424242),
    Color highlightColor = const Color(0xFF616161),
    Color secondaryHighlightColor = const Color(0xFF757575),
    BorderRadius borderRadius = const BorderRadius.all(Radius.circular(4)),
  }) {
    return SkeletonThemeData(
      baseColor: baseColor,
      highlightColor: highlightColor,
      secondaryHighlightColor: secondaryHighlightColor,
      borderRadius: borderRadius,
    );
  }

  factory SkeletonThemeData.of(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? SkeletonThemeData.dark() : const SkeletonThemeData();
  }
}

/// Skeleton animation types
enum SkeletonAnimationType {
  shimmer,
  pulse,
  chameleon,
}

/// Pre-built skeleton widgets
class Skeleton extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final SkeletonThemeData? theme;

  const Skeleton({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = theme ?? SkeletonThemeData.of(context);
    
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: themeData.baseColor,
        borderRadius: borderRadius ?? themeData.borderRadius,
      ),
    );
  }
}

/// Skeleton avatar
class SkeletonAvatar extends StatelessWidget {
  final double? size;
  final double? width;
  final double? height;
  final ShapeBorder shape;
  final SkeletonThemeData? theme;

  const SkeletonAvatar({
    super.key,
    this.size,
    this.width,
    this.height,
    this.shape = const CircleBorder(),
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = theme ?? SkeletonThemeData.of(context);
    final avatarSize = size ?? (width ?? height ?? 40.0);
    
    return Container(
      width: width ?? avatarSize,
      height: height ?? avatarSize,
      decoration: ShapeDecoration(
        color: themeData.baseColor,
        shape: shape,
      ),
    );
  }
}

/// Skeleton text line
class SkeletonLine extends StatelessWidget {
  final double? width;
  final double height;
  final SkeletonThemeData? theme;

  const SkeletonLine({
    super.key,
    this.width,
    this.height = 16.0,
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      width: width,
      height: height,
      theme: theme,
    );
  }
}

/// Skeleton paragraph with multiple lines
class SkeletonParagraph extends StatelessWidget {
  final int lines;
  final double lineHeight;
  final double? width;
  final SkeletonThemeData? theme;

  const SkeletonParagraph({
    super.key,
    this.lines = 3,
    this.lineHeight = 16.0,
    this.width,
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        lines,
        (index) {
          final isLastLine = index == lines - 1;
          final lineWidth = isLastLine 
              ? (width != null ? width! * 0.7 : null)
              : width;
          
          return Padding(
            padding: EdgeInsets.only(bottom: isLastLine ? 0 : 8.0),
            child: SkeletonLine(
              width: lineWidth,
              height: lineHeight,
              theme: theme,
            ),
          );
        },
      ),
    );
  }
}

/// Skeleton list tile
class SkeletonListTile extends StatelessWidget {
  final bool leading;
  final bool subtitle;
  final bool trailing;
  final SkeletonThemeData? theme;

  const SkeletonListTile({
    super.key,
    this.leading = true,
    this.subtitle = true,
    this.trailing = true,
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          if (leading) ...[
            SkeletonAvatar(size: 40, theme: theme),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonLine(width: double.infinity, theme: theme),
                if (subtitle) ...[
                  const SizedBox(height: 8),
                  SkeletonLine(width: double.infinity * 0.7, theme: theme),
                ],
              ],
            ),
          ),
          if (trailing) ...[
            const SizedBox(width: 16),
            Skeleton(width: 24, height: 24, theme: theme),
          ],
        ],
      ),
    );
  }
}

/// Skeleton card
class SkeletonCard extends StatelessWidget {
  final double? height;
  final double? width;
  final bool hasAvatar;
  final bool hasSubtitle;
  final int textLines;
  final EdgeInsetsGeometry? padding;
  final SkeletonThemeData? theme;

  const SkeletonCard({
    super.key,
    this.height,
    this.width,
    this.hasAvatar = true,
    this.hasSubtitle = true,
    this.textLines = 2,
    this.padding,
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: (theme ?? SkeletonThemeData.of(context)).baseColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hasAvatar) ...[
            Row(
              children: [
                SkeletonAvatar(size: 32, theme: theme),
                const SizedBox(width: 12),
                Expanded(
                  child: SkeletonLine(
                    width: double.infinity * 0.6,
                    theme: theme,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          SkeletonParagraph(
            lines: textLines,
            theme: theme,
          ),
          if (hasSubtitle) ...[
            const SizedBox(height: 8),
            SkeletonLine(
              width: double.infinity * 0.4,
              theme: theme,
            ),
          ],
        ],
      ),
    );
  }
}

/// Skeleton grid item
class SkeletonGridItem extends StatelessWidget {
  final double? aspectRatio;
  final bool hasImage;
  final bool hasSubtitle;
  final int textLines;
  final SkeletonThemeData? theme;

  const SkeletonGridItem({
    super.key,
    this.aspectRatio = 1.0,
    this.hasImage = true,
    this.hasSubtitle = true,
    this.textLines = 2,
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasImage)
          AspectRatio(
            aspectRatio: aspectRatio!,
            child: Skeleton(
              width: double.infinity,
              theme: theme,
            ),
          ),
        if (hasImage) const SizedBox(height: 8),
        SkeletonParagraph(
          lines: textLines,
          theme: theme,
        ),
      ],
    );
  }
}
