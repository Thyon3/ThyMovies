import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Modern accessibility utilities and widgets
/// 
/// This provides comprehensive accessibility features including:
/// - Screen reader support
/// - High contrast mode
/// - Font size scaling
/// - Focus management
/// - Semantic labels
/// - Alternative text support

/// Accessibility settings provider
class AccessibilitySettings extends ChangeNotifier {
  bool _highContrast = false;
  bool _reduceMotion = false;
  bool _screenReaderEnabled = false;
  double _fontScale = 1.0;
  bool _largeTextEnabled = false;
  bool _boldTextEnabled = false;
  bool _showButtonLabels = true;

  // Getters
  bool get highContrast => _highContrast;
  bool get reduceMotion => _reduceMotion;
  bool get screenReaderEnabled => _screenReaderEnabled;
  double get fontScale => _fontScale;
  bool get largeTextEnabled => _largeTextEnabled;
  bool get boldTextEnabled => _boldTextEnabled;
  bool get showButtonLabels => _showButtonLabels;

  // Setters
  void setHighContrast(bool value) {
    if (_highContrast != value) {
      _highContrast = value;
      notifyListeners();
    }
  }

  void setReduceMotion(bool value) {
    if (_reduceMotion != value) {
      _reduceMotion = value;
      notifyListeners();
    }
  }

  void setScreenReaderEnabled(bool value) {
    if (_screenReaderEnabled != value) {
      _screenReaderEnabled = value;
      notifyListeners();
    }
  }

  void setFontScale(double value) {
    if (_fontScale != value) {
      _fontScale = value.clamp(0.5, 3.0);
      notifyListeners();
    }
  }

  void setLargeTextEnabled(bool value) {
    if (_largeTextEnabled != value) {
      _largeTextEnabled = value;
      notifyListeners();
    }
  }

  void setBoldTextEnabled(bool value) {
    if (_boldTextEnabled != value) {
      _boldTextEnabled = value;
      notifyListeners();
    }
  }

  void setShowButtonLabels(bool value) {
    if (_showButtonLabels != value) {
      _showButtonLabels = value;
      notifyListeners();
    }
  }

  /// Reset all settings to default
  void reset() {
    _highContrast = false;
    _reduceMotion = false;
    _screenReaderEnabled = false;
    _fontScale = 1.0;
    _largeTextEnabled = false;
    _boldTextEnabled = false;
    _showButtonLabels = true;
    notifyListeners();
  }
}

/// Accessibility settings provider
final accessibilitySettingsProvider = ChangeNotifierProvider<AccessibilitySettings>(
  (ref) => AccessibilitySettings(),
);

/// Accessible button widget
class AccessibleButton extends StatelessWidget {
  final String label;
  final String? semanticLabel;
  final String? hint;
  final VoidCallback? onPressed;
  final Widget? icon;
  final ButtonStyle? style;
  final bool enabled;
  final bool showLabel;
  final bool isImportant;

  const AccessibleButton({
    super.key,
    required this.label,
    this.semanticLabel,
    this.hint,
    this.onPressed,
    this.icon,
    this.style,
    this.enabled = true,
    this.showLabel = true,
    this.isImportant = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel ?? label,
      hint: hint,
      button: true,
      enabled: enabled,
      excludeSemantics: true,
      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,
        style: style,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              icon!,
              if (showLabel) const SizedBox(width: 8),
            ],
            if (showLabel)
              Consumer(
                builder: (context, ref, child) {
                  final settings = ref.watch(accessibilitySettingsProvider);
                  return Text(
                    label,
                    style: TextStyle(
                      fontSize: _getAdaptiveFontSize(settings),
                      fontWeight: settings.boldTextEnabled ? FontWeight.bold : FontWeight.normal,
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  double _getAdaptiveFontSize(AccessibilitySettings settings) {
    double baseSize = 14.0;
    
    if (settings.largeTextEnabled) {
      baseSize *= 1.2;
    }
    
    baseSize *= settings.fontScale;
    
    return baseSize;
  }
}

/// Accessible text widget
class AccessibleText extends StatelessWidget {
  final String text;
  final String? semanticLabel;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool isHeading;
  final int? headingLevel;

  const AccessibleText({
    super.key,
    required this.text,
    this.semanticLabel,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.isHeading = false,
    this.headingLevel,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final settings = ref.watch(accessibilitySettingsProvider);
        
        return Semantics(
          label: semanticLabel ?? text,
          heading: isHeading,
          textField: false,
          excludeSemantics: true,
          child: Text(
            text,
            style: _getAdaptiveTextStyle(settings, style),
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
          ),
        );
      },
    );
  }

  TextStyle _getAdaptiveTextStyle(AccessibilitySettings settings, TextStyle? baseStyle) {
    TextStyle adaptiveStyle = baseStyle ?? const TextStyle();
    
    // Apply font scaling
    double fontSize = adaptiveStyle.fontSize ?? 14.0;
    if (settings.largeTextEnabled) {
      fontSize *= 1.2;
    }
    fontSize *= settings.fontScale;
    
    adaptiveStyle = adaptiveStyle.copyWith(fontSize: fontSize);
    
    // Apply bold text if enabled
    if (settings.boldTextEnabled) {
      adaptiveStyle = adaptiveStyle.copyWith(
        fontWeight: FontWeight.bold,
      );
    }
    
    // Apply high contrast if enabled
    if (settings.highContrast) {
      adaptiveStyle = adaptiveStyle.copyWith(
        color: _getHighContrastColor(adaptiveStyle.color),
      );
    }
    
    return adaptiveStyle;
  }

  Color _getHighContrastColor(Color? color) {
    if (color == null) return Colors.black;
    
    // Convert to high contrast equivalent
    final luminance = color.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}

/// Accessible text field widget
class AccessibleTextField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? semanticLabel;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool enabled;
  final int maxLines;
  final int? maxLength;

  const AccessibleTextField({
    super.key,
    this.label,
    this.hint,
    this.semanticLabel,
    this.errorText,
    this.controller,
    this.onChanged,
    this.onTap,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.done,
    this.enabled = true,
    this.maxLines = 1,
    this.maxLength,
  });

  @override
  State<AccessibleTextField> createState() => _AccessibleTextFieldState();
}

class _AccessibleTextFieldState extends State<AccessibleTextField> {
  late FocusNode _focusNode;
  bool _isFocused = false;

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

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final settings = ref.watch(accessibilitySettingsProvider);
        
        return Semantics(
          label: widget.semanticLabel ?? widget.label,
          hint: widget.hint,
          textField: true,
          enabled: widget.enabled,
          excludeSemantics: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.label != null) ...[
                AccessibleText(
                  widget.label!,
                  isHeading: true,
                  style: TextStyle(
                    fontSize: _getAdaptiveFontSize(settings),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                onChanged: widget.onChanged,
                onTap: widget.onTap,
                obscureText: widget.obscureText,
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                enabled: widget.enabled,
                maxLines: widget.maxLines,
                maxLength: widget.maxLength,
                style: TextStyle(
                  fontSize: _getAdaptiveFontSize(settings),
                  fontWeight: settings.boldTextEnabled ? FontWeight.bold : FontWeight.normal,
                ),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  errorText: widget.errorText,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: settings.highContrast 
                          ? (_isFocused ? Colors.black : Colors.grey.shade800)
                          : Colors.grey,
                      width: settings.highContrast ? 2.0 : 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: settings.highContrast ? Colors.black : Colors.blue,
                      width: settings.highContrast ? 3.0 : 2.0,
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  double _getAdaptiveFontSize(AccessibilitySettings settings) {
    double baseSize = 16.0;
    
    if (settings.largeTextEnabled) {
      baseSize *= 1.2;
    }
    
    baseSize *= settings.fontScale;
    
    return baseSize;
  }
}

/// Accessible card widget
class AccessibleCard extends StatelessWidget {
  final Widget child;
  final String? semanticLabel;
  final String? hint;
  final VoidCallback? onTap;
  final bool isImportant;
  final bool isSelectable;
  final bool isSelected;

  const AccessibleCard({
    super.key,
    required this.child,
    this.semanticLabel,
    this.hint,
    this.onTap,
    this.isImportant = false,
    this.isSelectable = false,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final settings = ref.watch(accessibilitySettingsProvider);
        
        return Semantics(
          label: semanticLabel,
          hint: hint,
          button: onTap != null,
          selected: isSelectable ? isSelected : null,
          excludeSemantics: true,
          child: GestureDetector(
            onTap: onTap,
            child: Card(
              elevation: isImportant ? 4.0 : 1.0,
              color: settings.highContrast 
                  ? (isSelected ? Colors.black : Colors.white)
                  : null,
              child: Container(
                decoration: settings.highContrast && isSelected
                    ? BoxDecoration(
                        border: Border.all(color: Colors.black, width: 3),
                        borderRadius: BorderRadius.circular(12),
                      )
                    : null,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Accessible image widget
class AccessibleImage extends StatelessWidget {
  final String imageUrl;
  final String semanticLabel;
  final String? hint;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;

  const AccessibleImage({
    super.key,
    required this.imageUrl,
    required this.semanticLabel,
    this.hint,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      hint: hint,
      image: true,
      excludeSemantics: true,
      child: Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ?? _buildErrorWidget();
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return placeholder ?? _buildLoadingWidget();
        },
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade300,
      child: const Icon(
        Icons.error_outline,
        color: Colors.grey,
        size: 48,
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

/// Accessibility helper utilities
class AccessibilityHelper {
  /// Check if screen reader is enabled
  static bool isScreenReaderEnabled(BuildContext context) {
    return MediaQuery.of(context).accessibleNavigation;
  }

  /// Check if high contrast is enabled
  static bool isHighContrastEnabled(BuildContext context) {
    return MediaQuery.of(context).highContrast;
  }

  /// Check if reduce motion is enabled
  static bool isReduceMotionEnabled(BuildContext context) {
    return MediaQuery.of(context).disableAnimations;
  }

  /// Check if bold text is enabled
  static bool isBoldTextEnabled(BuildContext context) {
    return MediaQuery.of(context).boldText;
  }

  /// Get appropriate font size based on accessibility settings
  static double getAdaptiveFontSize(
    BuildContext context,
    double baseSize, {
    bool useLargeText = true,
  }) {
    final mediaQuery = MediaQuery.of(context);
    double adaptiveSize = baseSize;

    if (useLargeText && mediaQuery.textScaleFactor > 1.0) {
      adaptiveSize *= mediaQuery.textScaleFactor;
    }

    if (mediaQuery.boldText) {
      // Slightly increase size for bold text
      adaptiveSize *= 1.05;
    }

    return adaptiveSize;
  }

  /// Announce message to screen reader
  static void announceToScreenReader(
    BuildContext context,
    String message, {
    bool assertive = false,
  }) {
    // This would typically use a package like 'flutter_accessibility'
    // or a platform-specific implementation
    // For now, we'll use the basic semantic announcement
    SemanticsService.announce(
      message,
      assertive ? TextDirection.ltr : TextDirection.rtl,
    );
  }

  /// Request focus to a widget
  static void requestFocus(BuildContext context, FocusNode focusNode) {
    FocusScope.of(context).requestFocus(focusNode);
  }

  /// Check if device supports accessibility features
  static bool supportsAccessibilityFeatures(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.accessibleNavigation ||
           mediaQuery.highContrast ||
           mediaQuery.disableAnimations ||
           mediaQuery.boldText ||
           mediaQuery.invertColors;
  }

  /// Get accessible color scheme
  static ColorScheme getAccessibleColorScheme(
    BuildContext context,
    ColorScheme baseScheme,
  ) {
    final mediaQuery = MediaQuery.of(context);
    
    if (!mediaQuery.highContrast) {
      return baseScheme;
    }

    return baseScheme.copyWith(
      primary: Colors.black,
      onPrimary: Colors.white,
      secondary: Colors.black,
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: Colors.black,
      error: Colors.red,
      onError: Colors.white,
    );
  }
}

/// Accessibility announcement widget
class AccessibilityAnnouncement extends StatefulWidget {
  final String message;
  final bool assertive;
  final Duration duration;

  const AccessibilityAnnouncement({
    super.key,
    required this.message,
    this.assertive = false,
    this.duration = const Duration(seconds: 3),
  });

  @override
  State<AccessibilityAnnouncement> createState() => _AccessibilityAnnouncementState();
}

class _AccessibilityAnnouncementState extends State<AccessibilityAnnouncement> {
  bool _shouldAnnounce = false;

  @override
  void initState() {
    super.initState();
    _scheduleAnnouncement();
  }

  void _scheduleAnnouncement() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          _shouldAnnounce = true;
        });
        
        // Announce the message
        AccessibilityHelper.announceToScreenReader(
          context,
          widget.message,
          assertive: widget.assertive,
        );
        
        // Hide the announcement after duration
        Future.delayed(widget.duration, () {
          if (mounted) {
            setState(() {
              _shouldAnnounce = false;
            });
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_shouldAnnounce) {
      return const SizedBox.shrink();
    }

    return Semantics(
      label: widget.message,
      liveRegion: true,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          widget.message,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
