import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Haptic feedback utility for modern app experience
/// 
/// This service provides various haptic feedback types
/// for better user interaction feedback
class HapticFeedbackService {
  static final HapticFeedbackService _instance = HapticFeedbackService._internal();
  
  factory HapticFeedbackService() => _instance;
  
  HapticFeedbackService._internal();

  /// Light impact haptic feedback
  void lightImpact() {
    HapticFeedback.lightImpact();
  }

  /// Medium impact haptic feedback
  void mediumImpact() {
    HapticFeedback.mediumImpact();
  }

  /// Heavy impact haptic feedback
  void heavyImpact() {
    HapticFeedback.heavyImpact();
  }

  /// Selection haptic feedback
  void selectionClick() {
    HapticFeedback.selectionClick();
  }

  /// Success haptic feedback
  void success() {
    HapticFeedback.mediumImpact();
  }

  /// Error haptic feedback
  void error() {
    HapticFeedback.heavyImpact();
  }

  /// Warning haptic feedback
  void warning() {
    HapticFeedback.lightImpact();
  }

  /// Notification haptic feedback
  void notification() {
    HapticFeedback.notification();
  }

  /// Custom haptic feedback with pattern
  void pattern(HapticPattern pattern) {
    switch (pattern) {
      case HapticPattern.single:
        HapticFeedback.lightImpact();
        break;
      case HapticPattern.double:
        HapticFeedback.lightImpact();
        Future.delayed(const Duration(milliseconds: 100), () {
          HapticFeedback.lightImpact();
        });
        break;
      case HapticPattern.triple:
        HapticFeedback.lightImpact();
        Future.delayed(const Duration(milliseconds: 100), () {
          HapticFeedback.lightImpact();
        });
        Future.delayed(const Duration(milliseconds: 200), () {
          HapticFeedback.lightImpact();
        });
        break;
      case HapticPattern.long:
        HapticFeedback.heavyImpact();
        break;
    }
  }

  /// Vibration pattern for different scenarios
  void vibrate(VibrationPattern pattern) {
    switch (pattern) {
      case VibrationPattern.short:
        HapticFeedback.lightImpact();
        break;
      case VibrationPattern.medium:
        HapticFeedback.mediumImpact();
        break;
      case VibrationPattern.long:
        HapticFeedback.heavyImpact();
        break;
      case VibrationPattern.pulse:
        _pulseVibration();
        break;
      case VibrationPattern.success:
        HapticFeedback.mediumImpact();
        break;
      case VibrationPattern.error:
        HapticFeedback.heavyImpact();
        break;
    }
  }

  /// Custom pulse vibration
  void _pulseVibration() {
    HapticFeedback.lightImpact();
    Future.delayed(const Duration(milliseconds: 100), () {
      HapticFeedback.lightImpact();
    });
    Future.delayed(const Duration(milliseconds: 200), () {
      HapticFeedback.lightImpact();
    });
  }
}

/// Haptic pattern types
enum HapticPattern {
  single,
  double,
  triple,
  long,
}

/// Vibration pattern types
enum VibrationPattern {
  short,
  medium,
  long,
  pulse,
  success,
  error,
}

/// Haptic feedback provider for Riverpod
final hapticFeedbackProvider = Provider<HapticFeedbackService>((ref) {
  return HapticFeedbackService();
});

/// Enhanced haptic feedback with context awareness
class EnhancedHapticFeedback {
  static void provideFeedback(HapticType type, {bool enabled = true}) {
    if (!enabled) return;

    switch (type) {
      case HapticType.tap:
        HapticFeedbackService().lightImpact();
        break;
      case HapticType.longPress:
        HapticFeedbackService().mediumImpact();
        break;
      case HapticType.success:
        HapticFeedbackService().success();
        break;
      case HapticType.error:
        HapticFeedbackService().error();
        break;
      case HapticType.warning:
        HapticFeedbackService().warning();
        break;
      case HapticType.navigation:
        HapticFeedbackService().selectionClick();
        break;
      case HapticType.selection:
        HapticFeedbackService().selectionClick();
        break;
      case HapticType.notification:
        HapticFeedbackService().notification();
        break;
    }
  }

  /// Context-aware feedback for buttons
  static void buttonTap() {
    provideFeedback(HapticType.tap);
  }

  /// Context-aware feedback for successful actions
  static void actionSuccess() {
    provideFeedback(HapticType.success);
  }

  /// Context-aware feedback for failed actions
  static void actionError() {
    provideFeedback(HapticType.error);
  }

  /// Context-aware feedback for navigation
  static void navigationAction() {
    provideFeedback(HapticType.navigation);
  }

  /// Context-aware feedback for selection
  static void selectionAction() {
    provideFeedback(HapticType.selection);
  }

  /// Context-aware feedback for notifications
  static void notificationAction() {
    provideFeedback(HapticType.notification);
  }
}

/// Haptic feedback types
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

/// Haptic feedback wrapper widget
class HapticFeedbackWrapper extends StatelessWidget {
  final Widget child;
  final HapticType? feedbackType;
  final bool enabled;
  final VoidCallback? onTap;

  const HapticFeedbackWrapper({
    super.key,
    required this.child,
    this.feedbackType,
    this.enabled = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (enabled) {
          if (feedbackType != null) {
            EnhancedHapticFeedback.provideFeedback(feedbackType!);
          }
        }
        onTap?.call();
      },
      onLongPress: () {
        if (enabled) {
          EnhancedHapticFeedback.provideFeedback(HapticType.longPress);
        }
      },
      child: child,
    );
  }
}

/// Haptic feedback button
class HapticButton extends StatelessWidget {
  final String? label;
  final Widget? icon;
  final VoidCallback? onPressed;
  final HapticType feedbackType;
  final ButtonStyle? style;
  final bool enabled;

  const HapticButton({
    super.key,
    this.label,
    this.icon,
    this.onPressed,
    this.feedbackType = HapticType.tap,
    this.style,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled ? () {
        EnhancedHapticFeedback.provideFeedback(feedbackType);
        onPressed?.call();
      } : null,
      style: style,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            icon!,
            const SizedBox(width: 8),
          ],
          if (label != null)
            Text(label!),
        ],
      ),
    );
  }
}

/// Haptic feedback icon button
class HapticIconButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback? onPressed;
  final HapticType feedbackType;
  final double? iconSize;
  final Color? color;
  final bool enabled;

  const HapticIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.feedbackType = HapticType.tap,
    this.iconSize,
    this.color,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: enabled ? () {
        EnhancedHapticFeedback.provideFeedback(feedbackType);
        onPressed?.call();
      } : null,
      icon: icon,
      iconSize: iconSize,
      color: color,
    );
  }
}

/// Haptic feedback card
class HapticCard extends StatelessWidget {
  final Widget child;
  final HapticType? feedbackType;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool enabled;

  const HapticCard({
    super.key,
    required this.child,
    this.feedbackType,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? () {
        if (feedbackType != null) {
          EnhancedHapticFeedback.provideFeedback(feedbackType!);
        }
        onTap?.call();
      } : null,
      onLongPress: enabled ? () {
        EnhancedHapticFeedback.provideFeedback(HapticType.longPress);
        onLongPress?.call();
      } : null,
      child: Card(
        child: child,
      ),
    );
  }
}
