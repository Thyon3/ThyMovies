import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Modern notification system with various types and animations
/// 
/// This provides a comprehensive notification system with:
/// - Multiple notification types (success, error, warning, info)
/// - Custom animations and transitions
/// - Queue management
/// - Auto-dismiss functionality
/// - Interactive notifications
class ModernNotificationSystem {
  static final ModernNotificationSystem _instance = ModernNotificationSystem._internal();
  
  factory ModernNotificationSystem() => _instance;
  
  ModernNotificationSystem._internal();

  final List<NotificationItem> _notifications = [];
  final StreamController<List<NotificationItem>> _controller = StreamController.broadcast();
  int _idCounter = 0;

  Stream<List<NotificationItem>> get notificationsStream => _controller.stream;

  /// Show a success notification
  void showSuccess(String message, {Duration? duration, VoidCallback? onTap}) {
    _showNotification(
      NotificationType.success,
      message,
      duration: duration,
      onTap: onTap,
    );
  }

  /// Show an error notification
  void showError(String message, {Duration? duration, VoidCallback? onTap}) {
    _showNotification(
      NotificationType.error,
      message,
      duration: duration,
      onTap: onTap,
    );
  }

  /// Show a warning notification
  void showWarning(String message, {Duration? duration, VoidCallback? onTap}) {
    _showNotification(
      NotificationType.warning,
      message,
      duration: duration,
      onTap: onTap,
    );
  }

  /// Show an info notification
  void showInfo(String message, {Duration? duration, VoidCallback? onTap}) {
    _showNotification(
      NotificationType.info,
      message,
      duration: duration,
      onTap: onTap,
    );
  }

  /// Show a custom notification
  void showCustom({
    required NotificationType type,
    required String title,
    required String message,
    Widget? icon,
    Color? backgroundColor,
    Color? textColor,
    Duration? duration,
    VoidCallback? onTap,
    VoidCallback? onDismiss,
    bool persistent = false,
  }) {
    final notification = NotificationItem(
      id: ++_idCounter,
      type: type,
      title: title,
      message: message,
      icon: icon,
      backgroundColor: backgroundColor,
      textColor: textColor,
      duration: duration,
      onTap: onTap,
      onDismiss: onDismiss,
      persistent: persistent,
      createdAt: DateTime.now(),
    );

    _addNotification(notification);
  }

  void _showNotification(
    NotificationType type,
    String message, {
    Duration? duration,
    VoidCallback? onTap,
  }) {
    final notification = NotificationItem(
      id: ++_idCounter,
      type: type,
      message: message,
      duration: duration ?? _getDefaultDuration(type),
      onTap: onTap,
      createdAt: DateTime.now(),
    );

    _addNotification(notification);
  }

  Duration _getDefaultDuration(NotificationType type) {
    switch (type) {
      case NotificationType.success:
        return const Duration(seconds: 3);
      case NotificationType.error:
        return const Duration(seconds: 5);
      case NotificationType.warning:
        return const Duration(seconds: 4);
      case NotificationType.info:
        return const Duration(seconds: 3);
    }
  }

  void _addNotification(NotificationItem notification) {
    _notifications.add(notification);
    _controller.add(List.from(_notifications));

    if (!notification.persistent && notification.duration != null) {
      Timer(notification.duration!, () {
        _removeNotification(notification.id);
      });
    }
  }

  void _removeNotification(int id) {
    _notifications.removeWhere((notification) => notification.id == id);
    _controller.add(List.from(_notifications));
  }

  /// Dismiss a specific notification
  void dismiss(int id) {
    final notification = _notifications.firstWhere(
      (n) => n.id == id,
      orElse: () => throw Exception('Notification not found'),
    );
    notification.onDismiss?.call();
    _removeNotification(id);
  }

  /// Dismiss all notifications
  void dismissAll() {
    for (final notification in _notifications) {
      notification.onDismiss?.call();
    }
    _notifications.clear();
    _controller.add([]);
  }

  /// Get all active notifications
  List<NotificationItem> get activeNotifications => List.from(_notifications);
}

/// Notification item model
class NotificationItem {
  final int id;
  final NotificationType type;
  final String? title;
  final String message;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final Duration? duration;
  final VoidCallback? onTap;
  final VoidCallback? onDismiss;
  final bool persistent;
  final DateTime createdAt;

  NotificationItem({
    required this.id,
    required this.type,
    this.title,
    required this.message,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.duration,
    this.onTap,
    this.onDismiss,
    this.persistent = false,
    required this.createdAt,
  });

  /// Get default background color for notification type
  Color get defaultBackgroundColor {
    switch (type) {
      case NotificationType.success:
        return Colors.green;
      case NotificationType.error:
        return Colors.red;
      case NotificationType.warning:
        return Colors.orange;
      case NotificationType.info:
        return Colors.blue;
    }
  }

  /// Get default text color for notification type
  Color get defaultTextColor => Colors.white;

  /// Get default icon for notification type
  Widget get defaultIcon {
    switch (type) {
      case NotificationType.success:
        return const Icon(Icons.check_circle, color: Colors.white);
      case NotificationType.error:
        return const Icon(Icons.error, color: Colors.white);
      case NotificationType.warning:
        return const Icon(Icons.warning, color: Colors.white);
      case NotificationType.info:
        return const Icon(Icons.info, color: Colors.white);
    }
  }
}

/// Notification type enum
enum NotificationType {
  success,
  error,
  warning,
  info,
}

/// Notification widget
class NotificationWidget extends StatefulWidget {
  final NotificationItem notification;
  final VoidCallback? onDismiss;
  final Animation<double> animation;

  const NotificationWidget({
    super.key,
    required this.notification,
    this.onDismiss,
    required this.animation,
  });

  @override
  State<NotificationWidget> createState() => _NotificationWidgetState();
}

class _NotificationWidgetState extends State<NotificationWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: -1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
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
      animation: Listenable.merge([_controller, widget.animation]),
      builder: (context, child) {
        return SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Transform.scale(
              scale: 1.0 - (widget.animation.value * 0.1),
              child: _buildNotificationCard(),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNotificationCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: widget.notification.backgroundColor ?? widget.notification.defaultBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: widget.notification.onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildIcon(),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.notification.title != null) ...[
                        Text(
                          widget.notification.title!,
                          style: TextStyle(
                            color: widget.notification.textColor ?? widget.notification.defaultTextColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                      Text(
                        widget.notification.message,
                        style: TextStyle(
                          color: widget.notification.textColor ?? widget.notification.defaultTextColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!widget.notification.persistent) ...[
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      widget.onDismiss?.call();
                      widget.notification.onDismiss?.call();
                    },
                    child: Icon(
                      Icons.close,
                      color: widget.notification.textColor ?? widget.notification.defaultTextColor,
                      size: 20,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: widget.notification.icon ?? widget.notification.defaultIcon,
    );
  }
}

/// Notification overlay widget
class NotificationOverlay extends StatefulWidget {
  final Widget child;

  const NotificationOverlay({
    super.key,
    required this.child,
  });

  @override
  State<NotificationOverlay> createState() => _NotificationOverlayState();
}

class _NotificationOverlayState extends State<NotificationOverlay>
    with TickerProviderStateMixin {
  final ModernNotificationSystem _notificationSystem = ModernNotificationSystem();
  final Map<int, AnimationController> _animationControllers = {};
  final Map<int, Animation<double>> _animations = {};

  @override
  void initState() {
    super.initState();
    _notificationSystem.notificationsStream.listen((notifications) {
      _updateAnimations(notifications);
    });
  }

  @override
  void dispose() {
    for (final controller in _animationControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _updateAnimations(List<NotificationItem> notifications) {
    // Remove animations for notifications that no longer exist
    final currentIds = notifications.map((n) => n.id).toSet();
    final idsToRemove = _animationControllers.keys.where((id) => !currentIds.contains(id));
    
    for (final id in idsToRemove) {
      _animationControllers[id]?.dispose();
      _animationControllers.remove(id);
      _animations.remove(id);
    }

    // Add animations for new notifications
    for (final notification in notifications) {
      if (!_animationControllers.containsKey(notification.id)) {
        final controller = AnimationController(
          duration: const Duration(milliseconds: 300),
          vsync: this,
        );
        
        final animation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: controller,
          curve: Curves.easeInOut,
        ));

        _animationControllers[notification.id] = controller;
        _animations[notification.id] = animation;
        controller.forward();
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        Positioned(
          top: MediaQuery.of(context).padding.top + 16,
          left: 0,
          right: 0,
          child: Column(
            children: _notificationSystem.activeNotifications.map((notification) {
              final animation = _animations[notification.id];
              if (animation == null) return const SizedBox.shrink();

              return NotificationWidget(
                notification: notification,
                animation: animation,
                onDismiss: () {
                  _notificationSystem.dismiss(notification.id);
                },
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

/// Notification provider for Riverpod
final notificationSystemProvider = Provider<ModernNotificationSystem>(
  (ref) => ModernNotificationSystem(),
);

/// Notification service wrapper
class NotificationService {
  static final ModernNotificationSystem _instance = ModernNotificationSystem();

  static void success(String message, {VoidCallback? onTap}) {
    _instance.showSuccess(message, onTap: onTap);
  }

  static void error(String message, {VoidCallback? onTap}) {
    _instance.showError(message, onTap: onTap);
  }

  static void warning(String message, {VoidCallback? onTap}) {
    _instance.showWarning(message, onTap: onTap);
  }

  static void info(String message, {VoidCallback? onTap}) {
    _instance.showInfo(message, onTap: onTap);
  }

  static void custom({
    required NotificationType type,
    required String title,
    required String message,
    Widget? icon,
    Color? backgroundColor,
    Color? textColor,
    Duration? duration,
    VoidCallback? onTap,
    VoidCallback? onDismiss,
    bool persistent = false,
  }) {
    _instance.showCustom(
      type: type,
      title: title,
      message: message,
      icon: icon,
      backgroundColor: backgroundColor,
      textColor: textColor,
      duration: duration,
      onTap: onTap,
      onDismiss: onDismiss,
      persistent: persistent,
    );
  }

  static void dismiss(int id) {
    _instance.dismiss(id);
  }

  static void dismissAll() {
    _instance.dismissAll();
  }

  static List<NotificationItem> get activeNotifications => _instance.activeNotifications;
}
