import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Advanced deployment configuration system
/// 
/// This provides comprehensive deployment support with:
/// - Environment configuration
/// - Feature flags
/// - Remote configuration
/// - A/B testing support
/// - Deployment analytics
/// - Build configuration management

/// Environment types
enum Environment {
  development,
  staging,
  production,
  testing,
}

/// Feature flags
class FeatureFlags {
  static const bool enableNewUI = true;
  static const bool enableAdvancedSearch = true;
  static const bool enableOfflineMode = true;
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;
  static const bool enablePerformanceMonitoring = true;
  static const bool enableBetaFeatures = false;
  static const bool enableExperimentalFeatures = false;
  static const bool enableDebugMenu = kDebugMode;
  static const bool enableRemoteConfig = true;
  static const bool enableABTesting = false;
  static const bool enablePushNotifications = true;
  static const bool enableLocationServices = false;
  static const bool enableCameraAccess = false;
  static const bool enableMicrophoneAccess = false;
}

/// Deployment configuration
class DeploymentConfig {
  static final DeploymentConfig _instance = DeploymentConfig._internal();
  
  factory DeploymentConfig() => _instance;
  
  DeploymentConfig._internal();

  Environment _environment = Environment.development;
  String _version = '1.0.0';
  String _buildNumber = '1';
  DateTime? _buildDate;
  String? _apiBaseUrl;
  String? _cdnBaseUrl;
  Map<String, dynamic> _remoteConfig = {};
  Map<String, dynamic> _abTestConfig = {};
  bool _isInitialized = false;

  /// Initialize deployment configuration
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await _loadEnvironmentVariables();
      await _loadRemoteConfig();
      await _loadABTestConfig();
      _isInitialized = true;
    } catch (e) {
      if (kDebugMode) {
        print('Failed to initialize DeploymentConfig: $e');
      }
    }
  }

  /// Load environment variables
  Future<void> _loadEnvironmentVariables() async {
    // Load from environment variables or constants
    const env = String.fromEnvironment('FLUTTER_ENV', defaultValue: 'development');
    
    switch (env.toLowerCase()) {
      case 'production':
        _environment = Environment.production;
        _apiBaseUrl = 'https://api.thymovies.com';
        _cdnBaseUrl = 'https://cdn.thymovies.com';
        break;
      case 'staging':
        _environment = Environment.staging;
        _apiBaseUrl = 'https://api-staging.thymovies.com';
        _cdnBaseUrl = 'https://cdn-staging.thymovies.com';
        break;
      case 'testing':
        _environment = Environment.testing;
        _apiBaseUrl = 'https://api-testing.thymovies.com';
        _cdnBaseUrl = 'https://cdn-testing.thymovies.com';
        break;
      default:
        _environment = Environment.development;
        _apiBaseUrl = 'http://localhost:8080';
        _cdnBaseUrl = 'http://localhost:3000';
    }

    // Load version info (in a real app, this would come from package_info)
    _version = '1.0.0';
    _buildNumber = '1';
    _buildDate = DateTime.now();
  }

  /// Load remote configuration
  Future<void> _loadRemoteConfig() async {
    if (!FeatureFlags.enableRemoteConfig) return;

    try {
      // In a real app, this would fetch from a remote config service
      // For now, we'll use mock data
      await Future.delayed(const Duration(milliseconds: 500));
      
      _remoteConfig = {
        'maintenance_mode': false,
        'force_update': false,
        'min_supported_version': '1.0.0',
        'announcement_banner': {
          'enabled': false,
          'message': '',
          'type': 'info',
        },
        'feature_flags': {
          'new_ui_enabled': true,
          'advanced_search_enabled': true,
          'offline_mode_enabled': true,
        },
        'api_endpoints': {
          'books': '/api/v1/books',
          'users': '/api/v1/users',
          'auth': '/api/v1/auth',
        },
        'rate_limits': {
          'api_calls_per_minute': 60,
          'search_calls_per_minute': 30,
        },
      };

      if (kDebugMode) {
        print('Remote config loaded: ${json.encode(_remoteConfig)}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Failed to load remote config: $e');
      }
      // Use default config on failure
      _remoteConfig = _getDefaultRemoteConfig();
    }
  }

  /// Load A/B test configuration
  Future<void> _loadABTestConfig() async {
    if (!FeatureFlags.enableABTesting) return;

    try {
      // In a real app, this would fetch from an A/B testing service
      // For now, we'll use mock data
      await Future.delayed(const Duration(milliseconds: 300));
      
      _abTestConfig = {
        'ui_variant': 'control', // 'control', 'variant_a', 'variant_b'
        'search_algorithm': 'default', // 'default', 'enhanced', 'ml_based'
        'onboarding_flow': 'standard', // 'standard', 'simplified', 'detailed'
        'pricing_display': 'standard', // 'standard', 'discounted', 'premium'
        'notification_timing': 'immediate', // 'immediate', 'batched', 'optimized'
        'cache_strategy': 'aggressive', // 'conservative', 'aggressive', 'adaptive'
      };

      if (kDebugMode) {
        print('A/B test config loaded: ${json.encode(_abTestConfig)}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Failed to load A/B test config: $e');
      }
      // Use default config on failure
      _abTestConfig = _getDefaultABTestConfig();
    }
  }

  /// Get default remote config
  Map<String, dynamic> _getDefaultRemoteConfig() {
    return {
      'maintenance_mode': false,
      'force_update': false,
      'min_supported_version': '1.0.0',
      'announcement_banner': {
        'enabled': false,
        'message': '',
        'type': 'info',
      },
      'feature_flags': {
        'new_ui_enabled': FeatureFlags.enableNewUI,
        'advanced_search_enabled': FeatureFlags.enableAdvancedSearch,
        'offline_mode_enabled': FeatureFlags.enableOfflineMode,
      },
      'api_endpoints': {
        'books': '/api/v1/books',
        'users': '/api/v1/users',
        'auth': '/api/v1/auth',
      },
      'rate_limits': {
        'api_calls_per_minute': 60,
        'search_calls_per_minute': 30,
      },
    };
  }

  /// Get default A/B test config
  Map<String, dynamic> _getDefaultABTestConfig() {
    return {
      'ui_variant': 'control',
      'search_algorithm': 'default',
      'onboarding_flow': 'standard',
      'pricing_display': 'standard',
      'notification_timing': 'immediate',
      'cache_strategy': 'aggressive',
    };
  }

  /// Get current environment
  Environment get environment => _environment;

  /// Get API base URL
  String get apiBaseUrl => _apiBaseUrl ?? 'http://localhost:8080';

  /// Get CDN base URL
  String get cdnBaseUrl => _cdnBaseUrl ?? 'http://localhost:3000';

  /// Get app version
  String get version => _version;

  /// Get build number
  String get buildNumber => _buildNumber;

  /// Get build date
  DateTime? get buildDate => _buildDate;

  /// Get remote config
  Map<String, dynamic> get remoteConfig => _remoteConfig;

  /// Get A/B test config
  Map<String, dynamic> get abTestConfig => _abTestConfig;

  /// Check if feature is enabled
  bool isFeatureEnabled(String featureName) {
    // Check local feature flags first
    switch (featureName) {
      case 'new_ui':
        return FeatureFlags.enableNewUI;
      case 'advanced_search':
        return FeatureFlags.enableAdvancedSearch;
      case 'offline_mode':
        return FeatureFlags.enableOfflineMode;
      case 'analytics':
        return FeatureFlags.enableAnalytics;
      case 'crash_reporting':
        return FeatureFlags.enableCrashReporting;
      case 'performance_monitoring':
        return FeatureFlags.enablePerformanceMonitoring;
      case 'beta_features':
        return FeatureFlags.enableBetaFeatures;
      case 'experimental_features':
        return FeatureFlags.enableExperimentalFeatures;
      case 'debug_menu':
        return FeatureFlags.enableDebugMenu;
      case 'remote_config':
        return FeatureFlags.enableRemoteConfig;
      case 'ab_testing':
        return FeatureFlags.enableABTesting;
      case 'push_notifications':
        return FeatureFlags.enablePushNotifications;
      case 'location_services':
        return FeatureFlags.enableLocationServices;
      case 'camera_access':
        return FeatureFlags.enableCameraAccess;
      case 'microphone_access':
        return FeatureFlags.enableMicrophoneAccess;
    }

    // Check remote config
    final remoteFlags = _remoteConfig['feature_flags'] as Map<String, dynamic>?;
    if (remoteFlags != null) {
      return remoteFlags['${featureName}_enabled'] ?? false;
    }

    return false;
  }

  /// Get A/B test variant
  String getABTestVariant(String testName) {
    return _abTestConfig[testName] ?? 'control';
  }

  /// Check if app is in maintenance mode
  bool get isMaintenanceMode {
    return _remoteConfig['maintenance_mode'] ?? false;
  }

  /// Check if force update is required
  bool get isForceUpdateRequired {
    return _remoteConfig['force_update'] ?? false;
  }

  /// Get minimum supported version
  String get minSupportedVersion {
    return _remoteConfig['min_supported_version'] ?? '1.0.0';
  }

  /// Get announcement banner config
  Map<String, dynamic>? get announcementBanner {
    final banner = _remoteConfig['announcement_banner'] as Map<String, dynamic>?;
    if (banner == null || !(banner['enabled'] ?? false)) {
      return null;
    }
    return banner;
  }

  /// Get API endpoint
  String getApiEndpoint(String endpointName) {
    final endpoints = _remoteConfig['api_endpoints'] as Map<String, dynamic>?;
    return endpoints?[endpointName] ?? '/api/v1/$endpointName';
  }

  /// Get rate limit
  int getRateLimit(String limitName) {
    final limits = _remoteConfig['rate_limits'] as Map<String, dynamic>?;
    return limits?[limitName] ?? 60;
  }

  /// Check if current environment is production
  bool get isProduction => _environment == Environment.production;

  /// Check if current environment is development
  bool get isDevelopment => _environment == Environment.development;

  /// Check if current environment is staging
  bool get isStaging => _environment == Environment.staging;

  /// Check if current environment is testing
  bool get isTesting => _environment == Environment.testing;

  /// Get full version string
  String get fullVersion => '$_version+$_buildNumber';

  /// Get deployment info
  Map<String, dynamic> getDeploymentInfo() {
    return {
      'environment': _environment.toString(),
      'version': _version,
      'build_number': _buildNumber,
      'build_date': _buildDate?.toIso8601String(),
      'api_base_url': _apiBaseUrl,
      'cdn_base_url': _cdnBaseUrl,
      'is_production': isProduction,
      'is_development': isDevelopment,
      'is_staging': isStaging,
      'is_testing': isTesting,
      'feature_flags': {
        'new_ui': FeatureFlags.enableNewUI,
        'advanced_search': FeatureFlags.enableAdvancedSearch,
        'offline_mode': FeatureFlags.enableOfflineMode,
        'analytics': FeatureFlags.enableAnalytics,
        'crash_reporting': FeatureFlags.enableCrashReporting,
        'performance_monitoring': FeatureFlags.enablePerformanceMonitoring,
        'beta_features': FeatureFlags.enableBetaFeatures,
        'experimental_features': FeatureFlags.enableExperimentalFeatures,
        'debug_menu': FeatureFlags.enableDebugMenu,
        'remote_config': FeatureFlags.enableRemoteConfig,
        'ab_testing': FeatureFlags.enableABTesting,
        'push_notifications': FeatureFlags.enablePushNotifications,
        'location_services': FeatureFlags.enableLocationServices,
        'camera_access': FeatureFlags.enableCameraAccess,
        'microphone_access': FeatureFlags.enableMicrophoneAccess,
      },
      'remote_config': _remoteConfig,
      'ab_test_config': _abTestConfig,
    };
  }

  /// Update remote configuration
  Future<void> updateRemoteConfig(Map<String, dynamic> newConfig) async {
    _remoteConfig.addAll(newConfig);
    
    // In a real app, this would persist the config
    // For now, we'll just update the in-memory config
    
    if (kDebugMode) {
      print('Remote config updated: ${json.encode(_remoteConfig)}');
    }
  }

  /// Update A/B test configuration
  Future<void> updateABTestConfig(Map<String, dynamic> newConfig) async {
    _abTestConfig.addAll(newConfig);
    
    // In a real app, this would persist the config
    // For now, we'll just update the in-memory config
    
    if (kDebugMode) {
      print('A/B test config updated: ${json.encode(_abTestConfig)}');
    }
  }

  /// Reset to default configuration
  Future<void> resetToDefaults() async {
    _remoteConfig = _getDefaultRemoteConfig();
    _abTestConfig = _getDefaultABTestConfig();
    
    if (kDebugMode) {
      print('Configuration reset to defaults');
    }
  }

  /// Export configuration
  Map<String, dynamic> exportConfiguration() {
    return {
      'deployment_info': getDeploymentInfo(),
      'remote_config': _remoteConfig,
      'ab_test_config': _abTestConfig,
      'export_timestamp': DateTime.now().toIso8601String(),
    };
  }

  /// Validate configuration
  bool validateConfiguration() {
    // Basic validation
    if (_apiBaseUrl == null || _apiBaseUrl!.isEmpty) {
      return false;
    }

    if (_version.isEmpty) {
      return false;
    }

    // Environment-specific validation
    switch (_environment) {
      case Environment.production:
        return _validateProductionConfig();
      case Environment.staging:
        return _validateStagingConfig();
      case Environment.development:
        return _validateDevelopmentConfig();
      case Environment.testing:
        return _validateTestingConfig();
    }

    return true;
  }

  /// Validate production configuration
  bool _validateProductionConfig() {
    // Production should use HTTPS
    if (!_apiBaseUrl!.startsWith('https://')) {
      return false;
    }

    // Production should not have debug features enabled
    if (FeatureFlags.enableDebugMenu || FeatureFlags.enableExperimentalFeatures) {
      return false;
    }

    return true;
  }

  /// Validate staging configuration
  bool _validateStagingConfig() {
    // Staging should use HTTPS
    if (!_apiBaseUrl!.startsWith('https://')) {
      return false;
    }

    return true;
  }

  /// Validate development configuration
  bool _validateDevelopmentConfig() {
    // Development can use HTTP
    return true;
  }

  /// Validate testing configuration
  bool _validateTestingConfig() {
    // Testing can use HTTP
    return true;
  }
}

/// Environment-specific configuration
class EnvironmentConfig {
  static const Map<String, String> environmentConfig = {
    'development': 'Development',
    'staging': 'Staging',
    'production': 'Production',
    'testing': 'Testing',
  };

  static String getEnvironmentDisplayName(Environment env) {
    return environmentConfig[env.toString()] ?? 'Unknown';
  }

  static Color getEnvironmentColor(Environment env) {
    switch (env) {
      case Environment.development:
        return Colors.blue;
      case Environment.staging:
        return Colors.orange;
      case Environment.production:
        return Colors.green;
      case Environment.testing:
        return Colors.purple;
    }
  }

  static IconData getEnvironmentIcon(Environment env) {
    switch (env) {
      case Environment.development:
        return Icons.developer_mode;
      case Environment.staging:
        return Icons.cloud_upload;
      case Environment.production:
        return Icons.cloud_done;
      case Environment.testing:
        return Icons.bug_report;
    }
  }
}

/// Build configuration
class BuildConfig {
  static const bool isDebugBuild = kDebugMode;
  static const bool isProfileBuild = kProfileMode;
  static const bool isReleaseBuild = kReleaseMode;

  static String get buildMode {
    if (isDebugBuild) return 'debug';
    if (isProfileBuild) return 'profile';
    if (isReleaseBuild) return 'release';
    return 'unknown';
  }

  static bool get isProductionBuild => !isDebugBuild && !isProfileBuild;
}

/// Deployment utilities
class DeploymentUtils {
  /// Get platform-specific configuration
  static Map<String, dynamic> getPlatformConfig() {
    return {
      'platform': Platform.operatingSystem,
      'is_android': Platform.isAndroid,
      'is_ios': Platform.isIOS,
      'is_web': kIsWeb,
      'is_desktop': Platform.isWindows || Platform.isLinux || Platform.isMacOS,
    };
  }

  /// Get device-specific configuration
  static Map<String, dynamic> getDeviceConfig() {
    return {
      'device_info': 'Would be populated by device_info package',
      'screen_info': 'Would be populated by media query',
    };
  }

  /// Check if deployment is ready
  static bool isDeploymentReady() {
    // Basic checks to ensure deployment is ready
    return true; // In a real app, this would check various conditions
  }

  /// Generate deployment report
  static Map<String, dynamic> generateDeploymentReport(DeploymentConfig config) {
    return {
      'timestamp': DateTime.now().toIso8601String(),
      'deployment_info': config.getDeploymentInfo(),
      'platform_config': getPlatformConfig(),
      'device_config': getDeviceConfig(),
      'validation_status': config.validateConfiguration(),
      'build_config': {
        'build_mode': BuildConfig.buildMode,
        'is_debug': BuildConfig.isDebugBuild,
        'is_profile': BuildConfig.isProfileBuild,
        'is_release': BuildConfig.isReleaseBuild,
        'is_production': BuildConfig.isProductionBuild,
      },
    };
  }
}

/// Deployment widget for showing environment info
class EnvironmentBanner extends StatelessWidget {
  final DeploymentConfig config;

  const EnvironmentBanner({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    if (config.isProduction) {
      return const SizedBox.shrink(); // Don't show banner in production
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      color: EnvironmentConfig.getEnvironmentColor(config.environment),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            EnvironmentConfig.getEnvironmentIcon(config.environment),
            color: Colors.white,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            '${EnvironmentConfig.getEnvironmentDisplayName(config.environment)} - ${config.fullVersion}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// Feature flag widget
class FeatureFlagWidget extends StatelessWidget {
  final String featureName;
  final Widget child;
  final Widget? fallback;

  const FeatureFlagWidget({
    super.key,
    required this.featureName,
    required this.child,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    final config = DeploymentConfig();
    
    if (config.isFeatureEnabled(featureName)) {
      return child;
    }

    return fallback ?? const SizedBox.shrink();
  }
}
