import 'package:flutter/material.dart';

/// Responsive design utilities and widgets
/// 
/// This provides comprehensive responsive design capabilities
/// with breakpoint management, adaptive layouts, and device-specific optimizations

/// Breakpoint definitions for responsive design
class Breakpoints {
  static const double mobile = 600;
  static const double tablet = 1024;
  static const double desktop = 1440;
  static const double largeDesktop = 1920;
}

/// Device type enum
enum DeviceType {
  mobile,
  tablet,
  desktop,
  largeDesktop,
}

/// Responsive configuration
class ResponsiveConfig {
  final DeviceType deviceType;
  final double screenWidth;
  final double screenHeight;
  final EdgeInsets safeArea;
  final double pixelRatio;

  const ResponsiveConfig({
    required this.deviceType,
    required this.screenWidth,
    required this.screenHeight,
    required this.safeArea,
    required this.pixelRatio,
  });

  /// Check if device is mobile
  bool get isMobile => deviceType == DeviceType.mobile;

  /// Check if device is tablet
  bool get isTablet => deviceType == DeviceType.tablet;

  /// Check if device is desktop
  bool get isDesktop => deviceType == DeviceType.desktop;

  /// Check if device is large desktop
  bool get isLargeDesktop => deviceType == DeviceType.largeDesktop;

  /// Check if device is mobile or tablet
  bool get isMobileOrTablet => isMobile || isTablet;

  /// Check if device is desktop or large desktop
  bool get isDesktopOrLarge => isDesktop || isLargeDesktop;

  /// Get aspect ratio
  double get aspectRatio => screenWidth / screenHeight;

  /// Check if device is in landscape mode
  bool get isLandscape => screenWidth > screenHeight;

  /// Check if device is in portrait mode
  bool get isPortrait => screenHeight > screenWidth;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResponsiveConfig &&
          runtimeType == other.runtimeType &&
          deviceType == other.deviceType &&
          screenWidth == other.screenWidth &&
          screenHeight == other.screenHeight;

  @override
  int get hashCode =>
      deviceType.hashCode ^
      screenWidth.hashCode ^
      screenHeight.hashCode;
}

/// Responsive builder widget
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, ResponsiveConfig config) builder;
  final Widget? mobile;
  final Widget? tablet;
  final Widget? desktop;
  final Widget? largeDesktop;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
    this.mobile,
    this.tablet,
    this.desktop,
    this.largeDesktop,
  });

  @override
  Widget build(BuildContext context) {
    final config = ResponsiveConfig.of(context);

    if (largeDesktop != null && config.isLargeDesktop) {
      return largeDesktop!;
    }

    if (desktop != null && config.isDesktop) {
      return desktop!;
    }

    if (tablet != null && config.isTablet) {
      return tablet!;
    }

    if (mobile != null && config.isMobile) {
      return mobile!;
    }

    return builder(context, config);
  }
}

/// Responsive layout widget
class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final Widget? largeDesktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.largeDesktop,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      largeDesktop: largeDesktop,
      builder: (context, config) {
        return mobile; // Fallback
      },
    );
  }
}

/// Responsive value widget
class ResponsiveValue<T> {
  final T mobile;
  final T? tablet;
  final T? desktop;
  final T? largeDesktop;

  const ResponsiveValue({
    required this.mobile,
    this.tablet,
    this.desktop,
    this.largeDesktop,
  });

  T getValue(ResponsiveConfig config) {
    if (config.isLargeDesktop && largeDesktop != null) {
      return largeDesktop!;
    }

    if (config.isDesktop && desktop != null) {
      return desktop!;
    }

    if (config.isTablet && tablet != null) {
      return tablet!;
    }

    return mobile;
  }
}

/// Responsive extension on BuildContext
extension ResponsiveContext on BuildContext {
  /// Get responsive configuration
  ResponsiveConfig get responsiveConfig => ResponsiveConfig.of(this);

  /// Check if device is mobile
  bool get isMobile => responsiveConfig.isMobile;

  /// Check if device is tablet
  bool get isTablet => responsiveConfig.isTablet;

  /// Check if device is desktop
  bool get isDesktop => responsiveConfig.isDesktop;

  /// Check if device is large desktop
  bool get isLargeDesktop => responsiveConfig.isLargeDesktop;

  /// Get responsive value
  T responsiveValue<T>(ResponsiveValue<T> value) {
    return value.getValue(responsiveConfig);
  }

  /// Get responsive double value
  double responsiveDouble({
    required double mobile,
    double? tablet,
    double? desktop,
    double? largeDesktop,
  }) {
    return responsiveValue(ResponsiveValue(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      largeDesktop: largeDesktop,
    ));
  }

  /// Get responsive int value
  int responsiveInt({
    required int mobile,
    int? tablet,
    int? desktop,
    int? largeDesktop,
  }) {
    return responsiveValue(ResponsiveValue(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      largeDesktop: largeDesktop,
    ));
  }

  /// Get responsive padding
  EdgeInsets responsivePadding({
    required EdgeInsets mobile,
    EdgeInsets? tablet,
    EdgeInsets? desktop,
    EdgeInsets? largeDesktop,
  }) {
    return responsiveValue(ResponsiveValue(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      largeDesktop: largeDesktop,
    ));
  }

  /// Get responsive margin
  EdgeInsets responsiveMargin({
    required EdgeInsets mobile,
    EdgeInsets? tablet,
    EdgeInsets? desktop,
    EdgeInsets? largeDesktop,
  }) {
    return responsiveValue(ResponsiveValue(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      largeDesktop: largeDesktop,
    ));
  }

  /// Get responsive font size
  double responsiveFontSize({
    required double mobile,
    double? tablet,
    double? desktop,
    double? largeDesktop,
  }) {
    return responsiveDouble(
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      largeDesktop: largeDesktop,
    );
  }

  /// Get responsive width percentage
  double responsiveWidthPercentage(double percentage) {
    return MediaQuery.of(this).size.width * (percentage / 100);
  }

  /// Get responsive height percentage
  double responsiveHeightPercentage(double percentage) {
    return MediaQuery.of(this).size.height * (percentage / 100);
  }
}

/// Responsive grid widget
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int mobileColumns;
  final int? tabletColumns;
  final int? desktopColumns;
  final int? largeDesktopColumns;
  final double spacing;
  final double runSpacing;
  final EdgeInsets? padding;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisAlignment mainAxisAlignment;

  const ResponsiveGrid({
    super.key,
    required this.children,
    required this.mobileColumns,
    this.tabletColumns,
    this.desktopColumns,
    this.largeDesktopColumns,
    this.spacing = 16.0,
    this.runSpacing = 16.0,
    this.padding,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisAlignment = MainAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, config) {
        final columns = _getColumns(config);
        
        return Padding(
          padding: padding ?? EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: crossAxisAlignment,
            mainAxisAlignment: mainAxisAlignment,
            children: _buildRows(context, columns),
          ),
        );
      },
    );
  }

  int _getColumns(ResponsiveConfig config) {
    if (config.isLargeDesktop && largeDesktopColumns != null) {
      return largeDesktopColumns!;
    }

    if (config.isDesktop && desktopColumns != null) {
      return desktopColumns!;
    }

    if (config.isTablet && tabletColumns != null) {
      return tabletColumns!;
    }

    return mobileColumns;
  }

  List<Widget> _buildRows(BuildContext context, int columns) {
    final List<Widget> rows = [];
    
    for (int i = 0; i < children.length; i += columns) {
      final rowChildren = children
          .skip(i)
          .take(columns)
          .toList();
      
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _buildRowChildren(context, rowChildren),
        ),
      );
      
      if (i + columns < children.length) {
        rows.add(SizedBox(height: runSpacing));
      }
    }
    
    return rows;
  }

  List<Widget> _buildRowChildren(BuildContext context, List<Widget> rowChildren) {
    final List<Widget> expandedChildren = [];
    
    for (int i = 0; i < rowChildren.length; i++) {
      expandedChildren.add(Expanded(child: rowChildren[i]));
      
      if (i < rowChildren.length - 1) {
        expandedChildren.add(SizedBox(width: spacing));
      }
    }
    
    return expandedChildren;
  }
}

/// Responsive container widget
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double? maxWidth;
  final double? mobileMaxWidth;
  final double? tabletMaxWidth;
  final double? desktopMaxWidth;
  final double? largeDesktopMaxWidth;
  final EdgeInsets? padding;
  final Alignment alignment;
  final bool centerContent;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth,
    this.mobileMaxWidth,
    this.tabletMaxWidth,
    this.desktopMaxWidth,
    this.largeDesktopMaxWidth,
    this.padding,
    this.alignment = Alignment.center,
    this.centerContent = true,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, config) {
        final containerMaxWidth = _getMaxWidth(config);
        
        Widget container = Container(
          alignment: alignment,
          padding: padding,
          constraints: BoxConstraints(
            maxWidth: containerMaxWidth,
          ),
          child: child,
        );

        if (centerContent) {
          container = Center(child: container);
        }

        return container;
      },
    );
  }

  double _getMaxWidth(ResponsiveConfig config) {
    if (config.isLargeDesktop && largeDesktopMaxWidth != null) {
      return largeDesktopMaxWidth!;
    }

    if (config.isDesktop && desktopMaxWidth != null) {
      return desktopMaxWidth!;
    }

    if (config.isTablet && tabletMaxWidth != null) {
      return tabletMaxWidth!;
    }

    if (config.isMobile && mobileMaxWidth != null) {
      return mobileMaxWidth!;
    }

    return maxWidth ?? double.infinity;
  }
}

/// Responsive scaffold widget
class ResponsiveScaffold extends StatelessWidget {
  final Widget body;
  final Widget? appBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? persistentFooterButtons;
  final Widget? bottomSheet;
  final Color? backgroundColor;
  final bool extendBody;
  final bool extendBodyBehindAppBar;
  final bool resizeToAvoidBottomInset;

  const ResponsiveScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.drawer,
    this.endDrawer,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.persistentFooterButtons,
    this.bottomSheet,
    this.backgroundColor,
    this.extendBody = false,
    this.extendBodyBehindAppBar = false,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, config) {
        if (config.isDesktopOrLarge) {
          return _buildDesktopScaffold(context);
        } else {
          return _buildMobileScaffold(context);
        }
      },
    );
  }

  Widget _buildMobileScaffold(BuildContext context) {
    return Scaffold(
      appBar: appBar != null ? PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: appBar!,
      ) : null,
      drawer: drawer,
      endDrawer: endDrawer,
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      persistentFooterButtons: persistentFooterButtons?.toList(),
      bottomSheet: bottomSheet,
      backgroundColor: backgroundColor,
      extendBody: extendBody,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
    );
  }

  Widget _buildDesktopScaffold(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          if (drawer != null) ...[
            SizedBox(
              width: 300,
              child: drawer,
            ),
            const VerticalDivider(width: 1),
          ],
          Expanded(
            child: Column(
              children: [
                if (appBar != null) appBar!,
                Expanded(child: body),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: floatingActionButton,
      bottomSheet: bottomSheet,
      backgroundColor: backgroundColor,
      extendBody: extendBody,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
    );
  }
}

/// Responsive text widget
class ResponsiveText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final ResponsiveValue<double>? fontSize;
  final ResponsiveValue<FontWeight>? fontWeight;
  final ResponsiveValue<double>? letterSpacing;
  final ResponsiveValue<double>? wordSpacing;
  final ResponsiveValue<double>? height;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const ResponsiveText(
    this.text, {
    super.key,
    this.style,
    this.fontSize,
    this.fontWeight,
    this.letterSpacing,
    this.wordSpacing,
    this.height,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final config = ResponsiveConfig.of(context);
    
    return Text(
      text,
      style: (style ?? const TextStyle()).copyWith(
        fontSize: fontSize?.getValue(config),
        fontWeight: fontWeight?.getValue(config),
        letterSpacing: letterSpacing?.getValue(config),
        wordSpacing: wordSpacing?.getValue(config),
        height: height?.getValue(config),
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// Responsive configuration extension
extension ResponsiveConfigExtension on BuildContext {
  /// Get responsive configuration
  ResponsiveConfig get responsiveConfig {
    final mediaQuery = MediaQuery.of(this);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    final safeArea = mediaQuery.padding;
    final pixelRatio = mediaQuery.devicePixelRatio;

    DeviceType deviceType;
    if (screenWidth >= Breakpoints.largeDesktop) {
      deviceType = DeviceType.largeDesktop;
    } else if (screenWidth >= Breakpoints.desktop) {
      deviceType = DeviceType.desktop;
    } else if (screenWidth >= Breakpoints.tablet) {
      deviceType = DeviceType.tablet;
    } else {
      deviceType = DeviceType.mobile;
    }

    return ResponsiveConfig(
      deviceType: deviceType,
      screenWidth: screenWidth,
      screenHeight: screenHeight,
      safeArea: safeArea,
      pixelRatio: pixelRatio,
    );
  }
}
