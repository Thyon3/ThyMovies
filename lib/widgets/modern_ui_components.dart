import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Modern UI components library
/// 
/// This provides comprehensive modern UI components including:
/// - Modern buttons and inputs
/// - Cards and containers
/// - Navigation components
/// - Loading and progress indicators
/// - Dialogs and overlays
/// - Interactive components

/// Modern elevated button with multiple styles
class ModernButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonStyle style;
  final ModernButtonVariant variant;
  final ModernButtonSize size;
  final bool isLoading;
  final bool fullWidth;
  final Widget? icon;
  final bool showIcon;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final EdgeInsets? padding;
  final bool enabled;

  const ModernButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = const ButtonStyle(),
    this.variant = ModernButtonVariant.primary,
    this.size = ModernButtonSize.medium,
    this.isLoading = false,
    this.fullWidth = false,
    this.icon,
    this.showIcon = true,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
    this.padding,
    this.enabled = true,
  });

  @override
  State<ModernButton> createState() => _ModernButtonState();
}

class _ModernButtonState extends State<ModernButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _opacityAnimation = Tween<double>(
      begin: 1.0,
      end: 0.7,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  void _handleTapCancel() {
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveStyle = _getEffectiveStyle(theme);

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isLoading ? 1.0 : _scaleAnimation.value,
          child: Opacity(
            opacity: widget.enabled ? 1.0 : _opacityAnimation.value,
            child: SizedBox(
              width: widget.fullWidth ? double.infinity : null,
              child: ElevatedButton(
                onPressed: widget.enabled && !widget.isLoading ? widget.onPressed : null,
                style: effectiveStyle,
                child: _buildButtonContent(),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildButtonContent() {
    if (widget.isLoading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: _getIconSize(),
            height: _getIconSize(),
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                widget.foregroundColor ?? Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Loading...',
            style: TextStyle(
              fontSize: _getFontSize(),
              color: widget.foregroundColor ?? Colors.white,
            ),
          ),
        ],
      );
    }

    if (widget.icon != null && widget.showIcon) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            widget.icon,
            size: _getIconSize(),
            color: widget.foregroundColor ?? Colors.white,
          ),
          const SizedBox(width: 8),
          Text(
            widget.text,
            style: TextStyle(
              fontSize: _getFontSize(),
              color: widget.foregroundColor ?? Colors.white,
            ),
          ),
        ],
      );
    }

    return Text(
      widget.text,
      style: TextStyle(
        fontSize: _getFontSize(),
        color: widget.foregroundColor ?? Colors.white,
      ),
    );
  }

  ButtonStyle _getEffectiveStyle(ThemeData theme) {
    final borderRadius = widget.borderRadius ?? 12.0;
    final padding = widget.padding ?? _getPadding();
    final backgroundColor = widget.backgroundColor ?? _getBackgroundColor(theme);
    final foregroundColor = widget.foregroundColor ?? _getForegroundColor(theme);

    return widget.style.copyWith(
      backgroundColor: MaterialStateProperty.all(backgroundColor),
      foregroundColor: MaterialStateProperty.all(foregroundColor),
      padding: MaterialStateProperty.all(padding),
      shape: MaterialStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      elevation: MaterialStateProperty.all(_getElevation()),
      shadowColor: MaterialStateProperty.all(Colors.black.withOpacity(0.2)),
    );
  }

  Color _getBackgroundColor(ThemeData theme) {
    switch (widget.variant) {
      case ModernButtonVariant.primary:
        return theme.primaryColor;
      case ModernButtonVariant.secondary:
        return theme.colorScheme.secondary;
      case ModernButtonVariant.success:
        return Colors.green;
      case ModernButtonVariant.warning:
        return Colors.orange;
      case ModernButtonVariant.danger:
        return Colors.red;
      case ModernButtonVariant.outline:
        return Colors.transparent;
      case ModernButtonVariant.ghost:
        return Colors.transparent;
    }
  }

  Color _getForegroundColor(ThemeData theme) {
    switch (widget.variant) {
      case ModernButtonVariant.primary:
      case ModernButtonVariant.secondary:
      case ModernButtonVariant.success:
      case ModernButtonVariant.warning:
      case ModernButtonVariant.danger:
        return Colors.white;
      case ModernButtonVariant.outline:
      case ModernButtonVariant.ghost:
        return theme.primaryColor;
    }
  }

  double _getElevation() {
    switch (widget.variant) {
      case ModernButtonVariant.outline:
      case ModernButtonVariant.ghost:
        return 0.0;
      default:
        return 2.0;
    }
  }

  EdgeInsets _getPadding() {
    switch (widget.size) {
      case ModernButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
      case ModernButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: 24, vertical: 12);
      case ModernButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: 32, vertical: 16);
    }
  }

  double _getFontSize() {
    switch (widget.size) {
      case ModernButtonSize.small:
        return 14.0;
      case ModernButtonSize.medium:
        return 16.0;
      case ModernButtonSize.large:
        return 18.0;
    }
  }

  double _getIconSize() {
    switch (widget.size) {
      case ModernButtonSize.small:
        return 16.0;
      case ModernButtonSize.medium:
        return 20.0;
      case ModernButtonSize.large:
        return 24.0;
    }
  }
}

/// Modern button variants
enum ModernButtonVariant {
  primary,
  secondary,
  success,
  warning,
  danger,
  outline,
  ghost,
}

/// Modern button sizes
enum ModernButtonSize {
  small,
  medium,
  large,
}

/// Modern text field with validation and styling
class ModernTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final String? helperText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onSubmitted;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool enabled;
  final bool required;
  final int? maxLines;
  final int? maxLength;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final ModernTextFieldVariant variant;
  final ModernTextFieldSize size;
  final double? borderRadius;
  final EdgeInsets? padding;
  final String? Function(String)? validator;

  const ModernTextField({
    super.key,
    this.label,
    this.hint,
    this.errorText,
    this.helperText,
    this.controller,
    this.onChanged,
    this.onTap,
    this.onEditingComplete,
    this.onSubmitted,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.enabled = true,
    this.required = false,
    this.maxLines = 1,
    this.maxLength,
    this.prefixIcon,
    this.suffixIcon,
    this.variant = ModernTextFieldVariant.outlined,
    this.size = ModernTextFieldSize.medium,
    this.borderRadius,
    this.padding,
    this.validator,
  });

  @override
  State<ModernTextField> createState() => _ModernTextFieldState();
}

class _ModernTextFieldState extends State<ModernTextField> {
  late FocusNode _focusNode;
  bool _isFocused = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _validateInput(String value) {
    if (widget.validator != null) {
      final error = widget.validator!(value);
      setState(() {
        _errorText = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: TextStyle(
              fontSize: _getLabelFontSize(),
              fontWeight: FontWeight.w500,
              color: _isFocused ? Theme.of(context).primaryColor : Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
        ],
        TextFormField(
          controller: widget.controller,
          focusNode: _focusNode,
          onChanged: (value) {
            _validateInput(value);
            widget.onChanged?.call(value);
          },
          onTap: widget.onTap,
          onEditingComplete: widget.onEditingComplete,
          onFieldSubmitted: widget.onSubmitted,
          obscureText: widget.obscureText,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          enabled: widget.enabled,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          style: TextStyle(
            fontSize: _getFontSize(),
            color: widget.enabled ? Colors.black : Colors.grey,
          ),
          decoration: _getInputDecoration(),
        ),
        if (_errorText != null || widget.errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            _errorText ?? widget.errorText!,
            style: TextStyle(
              fontSize: 12,
              color: Colors.red,
            ),
          ),
        ],
        if (widget.helperText != null) ...[
          const SizedBox(height: 4),
          Text(
            widget.helperText!,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ],
    );
  }

  InputDecoration _getInputDecoration() {
    final borderRadius = widget.borderRadius ?? 12.0;
    final padding = widget.padding ?? _getPadding();

    return InputDecoration(
      hintText: widget.hint,
      prefixIcon: widget.prefixIcon,
      suffixIcon: widget.suffixIcon,
      border: _getBorder(borderRadius),
      enabledBorder: _getBorder(borderRadius),
      focusedBorder: _getFocusedBorder(borderRadius),
      errorBorder: _getErrorBorder(borderRadius),
      focusedErrorBorder: _getErrorBorder(borderRadius),
      disabledBorder: _getDisabledBorder(borderRadius),
      contentPadding: padding,
      filled: widget.variant == ModernTextFieldVariant.filled,
      fillColor: widget.variant == ModernTextFieldVariant.filled
          ? Colors.grey.shade100
          : null,
    );
  }

  InputBorder _getBorder(double radius) {
    switch (widget.variant) {
      case ModernTextFieldVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: Colors.grey.shade300),
        );
      case ModernTextFieldVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: Colors.transparent),
        );
      case ModernTextFieldVariant.underline:
        return UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
        );
    }
  }

  InputBorder _getFocusedBorder(double radius) {
    switch (widget.variant) {
      case ModernTextFieldVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
        );
      case ModernTextFieldVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
        );
      case ModernTextFieldVariant.underline:
        return UnderlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
        );
    }
  }

  InputBorder _getErrorBorder(double radius) {
    switch (widget.variant) {
      case ModernTextFieldVariant.outlined:
      case ModernTextFieldVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: const BorderSide(color: Colors.red),
        );
      case ModernTextFieldVariant.underline:
        return const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        );
    }
  }

  InputBorder _getDisabledBorder(double radius) {
    switch (widget.variant) {
      case ModernTextFieldVariant.outlined:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: Colors.grey.shade200),
        );
      case ModernTextFieldVariant.filled:
        return OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: Colors.transparent),
        );
      case ModernTextFieldVariant.underline:
        return UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade200),
        );
    }
  }

  EdgeInsets _getPadding() {
    switch (widget.size) {
      case ModernTextFieldSize.small:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
      case ModernTextFieldSize.medium:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
      case ModernTextFieldSize.large:
        return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
    }
  }

  double _getLabelFontSize() {
    switch (widget.size) {
      case ModernTextFieldSize.small:
        return 14.0;
      case ModernTextFieldSize.medium:
        return 16.0;
      case ModernTextFieldSize.large:
        return 18.0;
    }
  }

  double _getFontSize() {
    switch (widget.size) {
      case ModernTextFieldSize.small:
        return 14.0;
      case ModernTextFieldSize.medium:
        return 16.0;
      case ModernTextFieldSize.large:
        return 18.0;
    }
  }
}

/// Modern text field variants
enum ModernTextFieldVariant {
  outlined,
  filled,
  underline,
}

/// Modern text field sizes
enum ModernTextFieldSize {
  small,
  medium,
  large,
}

/// Modern card with enhanced styling
class ModernCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? shadowColor;
  final double? elevation;
  final VoidCallback? onTap;
  final bool isClickable;
  final Border? border;
  final bool showRipple;

  const ModernCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.backgroundColor,
    this.shadowColor,
    this.elevation,
    this.onTap,
    this.isClickable = false,
    this.border,
    this.showRipple = true,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = widget.borderRadius ?? 16.0;
    final elevation = widget.elevation ?? 4.0;
    final shadowColor = widget.shadowColor ?? Colors.black.withOpacity(0.1);

    Widget cardChild = Container(
      padding: widget.padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
        border: widget.border,
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: elevation,
            offset: Offset(0, elevation / 2),
          ),
        ],
      ),
      child: widget.child,
    );

    if (widget.isClickable || widget.onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          splashColor: widget.showRipple ? null : Colors.transparent,
          highlightColor: widget.showRipple ? null : Colors.transparent,
          child: cardChild,
        ),
      );
    }

    return Container(
      margin: widget.margin,
      child: cardChild,
    );
  }
}

/// Modern chip component
class ModernChip extends StatelessWidget {
  final String label;
  final Widget? avatar;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;
  final ModernChipVariant variant;
  final ModernChipSize size;
  final Color? backgroundColor;
  final Color? textColor;
  final bool selected;
  final bool deletable;

  const ModernChip({
    super.key,
    required this.label,
    this.avatar,
    this.onDelete,
    this.onTap,
    this.variant = ModernChipVariant.outlined,
    this.size = ModernChipSize.medium,
    this.backgroundColor,
    this.textColor,
    this.selected = false,
    this.deletable = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: _getPadding(),
        decoration: _getDecoration(context),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.avatar != null) ...[
              widget.avatar!,
              const SizedBox(width: 8),
            ],
            Text(
              widget.label,
              style: TextStyle(
                fontSize: _getFontSize(),
                color: widget.textColor ?? _getTextColor(context),
                fontWeight: FontWeight.w500,
              ),
            ),
            if (widget.deletable && widget.onDelete != null) ...[
              const SizedBox(width: 8),
              GestureDetector(
                onTap: widget.onDelete,
                child: Icon(
                  Icons.close,
                  size: _getIconSize(),
                  color: widget.textColor ?? _getTextColor(context),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  EdgeInsets _getPadding() {
    switch (widget.size) {
      case ModernChipSize.small:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
      case ModernChipSize.medium:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 6);
      case ModernChipSize.large:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 8);
    }
  }

  BoxDecoration _getDecoration(BuildContext context) {
    final borderRadius = BorderRadius.circular(20.0);
    final backgroundColor = widget.backgroundColor ?? _getBackgroundColor(context);
    final border = widget.variant == ModernChipVariant.outlined
        ? Border.all(color: backgroundColor, width: 1)
        : null;

    return BoxDecoration(
      color: widget.variant == ModernChipVariant.filled ? backgroundColor : null,
      border: border,
      borderRadius: borderRadius,
    );
  }

  Color _getBackgroundColor(BuildContext context) {
    if (widget.selected) {
      return Theme.of(context).primaryColor;
    }

    switch (widget.variant) {
      case ModernChipVariant.filled:
        return Theme.of(context).colorScheme.secondary;
      case ModernChipVariant.outlined:
        return Colors.transparent;
    }
  }

  Color _getTextColor(BuildContext context) {
    if (widget.selected) {
      return Colors.white;
    }

    switch (widget.variant) {
      case ModernChipVariant.filled:
        return Colors.white;
      case ModernChipVariant.outlined:
        return Theme.of(context).primaryColor;
    }
  }

  double _getFontSize() {
    switch (widget.size) {
      case ModernChipSize.small:
        return 12.0;
      case ModernChipSize.medium:
        return 14.0;
      case ModernChipSize.large:
        return 16.0;
    }
  }

  double _getIconSize() {
    switch (widget.size) {
      case ModernChipSize.small:
        return 14.0;
      case ModernChipSize.medium:
        return 16.0;
      case ModernChipSize.large:
        return 18.0;
    }
  }
}

/// Modern chip variants
enum ModernChipVariant {
  filled,
  outlined,
}

/// Modern chip sizes
enum ModernChipSize {
  small,
  medium,
  large,
}

/// Modern progress indicator with multiple styles
class ModernProgressIndicator extends StatefulWidget {
  final double value;
  final double? maxValue;
  final ModernProgressVariant variant;
  final ModernProgressSize size;
  final Color? backgroundColor;
  final Color? progressColor;
  final String? label;
  final bool showPercentage;
  final double? borderRadius;

  const ModernProgressIndicator({
    super.key,
    required this.value,
    this.maxValue = 100.0,
    this.variant = ModernProgressVariant.linear,
    this.size = ModernProgressSize.medium,
    this.backgroundColor,
    this.progressColor,
    this.label,
    this.showPercentage = false,
    this.borderRadius,
  });

  @override
  State<ModernProgressIndicator> createState() => _ModernProgressIndicatorState();
}

class _ModernProgressIndicatorState extends State<ModernProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: widget.value / (widget.maxValue ?? 100.0),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.variant) {
      case ModernProgressVariant.linear:
        return _buildLinearProgress(context);
      case ModernProgressVariant.circular:
        return _buildCircularProgress(context);
      case ModernProgressVariant.pulse:
        return _buildPulseProgress(context);
    }
  }

  Widget _buildLinearProgress(BuildContext context) {
    final borderRadius = widget.borderRadius ?? 8.0;
    final backgroundColor = widget.backgroundColor ?? Colors.grey.shade300;
    final progressColor = widget.progressColor ?? Theme.of(context).primaryColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
        ],
        AnimatedBuilder(
          animation: _progressAnimation,
          builder: (context, child) {
            return Container(
              height: _getHeight(),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(borderRadius),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: _progressAnimation.value.clamp(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: progressColor,
                      borderRadius: BorderRadius.circular(borderRadius),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        if (widget.showPercentage) ...[
          const SizedBox(height: 4),
          AnimatedBuilder(
            animation: _progressAnimation,
            builder: (context, child) {
              final percentage = (_progressAnimation.value * 100).round();
              return Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: 12,
                  color: progressColor,
                  fontWeight: FontWeight.w500,
                ),
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _buildCircularProgress(BuildContext context) {
    final backgroundColor = widget.backgroundColor ?? Colors.grey.shade300;
    final progressColor = widget.progressColor ?? Theme.of(context).primaryColor;
    final size = _getSize();

    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: _progressAnimation,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: _progressAnimation.value.clamp(0.0, 1.0),
                strokeWidth: _getStrokeWidth(),
                backgroundColor: backgroundColor,
                valueColor: AlwaysStoppedAnimation<Color>(progressColor),
              ),
              if (widget.label != null || widget.showPercentage)
                Center(
                  child: widget.showPercentage
                      ? Text(
                          '${(_progressAnimation.value * 100).round()}%',
                          style: TextStyle(
                            fontSize: _getFontSize(),
                            fontWeight: FontWeight.bold,
                            color: progressColor,
                          ),
                        )
                      : Text(
                          widget.label!,
                          style: TextStyle(
                            fontSize: _getFontSize(),
                            fontWeight: FontWeight.bold,
                            color: progressColor,
                          ),
                        ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPulseProgress(BuildContext context) {
    final progressColor = widget.progressColor ?? Theme.of(context).primaryColor;
    final size = _getSize();

    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: _progressAnimation,
        builder: (context, child) {
          return Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: progressColor.withOpacity(0.2),
            ),
            child: Center(
              child: Container(
                width: size * _progressAnimation.value,
                height: size * _progressAnimation.value,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: progressColor,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  double _getHeight() {
    switch (widget.size) {
      case ModernProgressSize.small:
        return 4.0;
      case ModernProgressSize.medium:
        return 8.0;
      case ModernProgressSize.large:
        return 12.0;
    }
  }

  double _getSize() {
    switch (widget.size) {
      case ModernProgressSize.small:
        return 24.0;
      case ModernProgressSize.medium:
        return 32.0;
      case ModernProgressSize.large:
        return 48.0;
    }
  }

  double _getStrokeWidth() {
    switch (widget.size) {
      case ModernProgressSize.small:
        return 2.0;
      case ModernProgressSize.medium:
        return 3.0;
      case ModernProgressSize.large:
        return 4.0;
    }
  }

  double _getFontSize() {
    switch (widget.size) {
      case ModernProgressSize.small:
        return 10.0;
      case ModernProgressSize.medium:
        return 12.0;
      case ModernProgressSize.large:
        return 14.0;
    }
  }
}

/// Modern progress variants
enum ModernProgressVariant {
  linear,
  circular,
  pulse,
}

/// Modern progress sizes
enum ModernProgressSize {
  small,
  medium,
  large,
}
