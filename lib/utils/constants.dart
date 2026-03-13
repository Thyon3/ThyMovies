/// Application constants
/// 
/// This file contains all the constant values used throughout the application
/// Centralized for easy maintenance and consistency

class AppConstants {
  // App information
  static const String appName = 'ThyMovies';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Modern Flutter Application for Movies';
  
  // API endpoints
  static const String apiBaseUrl = 'https://api.thymovies.com';
  static const String apiVersion = 'v1';
  
  // API endpoints
  static const String booksEndpoint = '/books';
  static const String usersEndpoint = '/users';
  static const String authEndpoint = '/auth';
  static const String searchEndpoint = '/search';
  static const String categoriesEndpoint = '/categories';
  
  // Cache keys
  static const String cacheKeyBooks = 'cached_books';
  static const String cacheKeyUsers = 'cached_users';
  static const String cacheKeyCategories = 'cached_categories';
  
  // Storage keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String settingsKey = 'app_settings';
  static const String languageKey = 'app_language';
  static const String themeKey = 'app_theme';
  
  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration cacheTimeout = Duration(hours: 1);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration debounceDuration = Duration(milliseconds: 500);
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int maxUsernameLength = 50;
  static const int maxSearchLength = 100;
  
  // File sizes
  static const int maxImageSizeBytes = 10 * 1024 * 1024; // 10MB
  static const int maxFileSizeBytes = 50 * 1024 * 1024; // 50MB
  
  // Error messages
  static const String errorNetwork = 'Network error occurred';
  static const String errorTimeout = 'Request timed out';
  static const String errorUnauthorized = 'Unauthorized access';
  static const String errorNotFound = 'Resource not found';
  static const String errorServer = 'Internal server error';
  
  // Success messages
  static const String successLogin = 'Login successful';
  static const String successLogout = 'Logout successful';
  static const String successSave = 'Changes saved successfully';
  static const String successDelete = 'Item deleted successfully';
  
  // URLs
  static const String privacyPolicyUrl = 'https://thymovies.com/privacy';
  static const String termsOfServiceUrl = 'https://thymovies.com/terms';
  static const String supportUrl = 'https://thymovies.com/support';
  
  // Social media
  static const String twitterUrl = 'https://twitter.com/thymovies';
  static const String facebookUrl = 'https://facebook.com/thymovies';
  static const String instagramUrl = 'https://instagram.com/thymovies';
  
  // Colors
  static const int primaryColorValue = 0xFF6750A4;
  static const int secondaryColorValue = 0xFF625B71;
  static const int errorColorValue = 0xFFB00020;
  static const int successColorValue = 0xFF4CAF50;
  static const int warningColorValue = 0xFFFF9800;
  
  // Dimensions
  static const double defaultBorderRadius = 12.0;
  static const double defaultElevation = 4.0;
  static const double defaultSpacing = 16.0;
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  
  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 150);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;
  
  // Regular expressions
  static const String emailRegex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phoneRegex = r'^\+?[0-9]{10,15}$';
  static const String passwordRegex = r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{8,}$';
  
  // Feature flags
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;
  static const bool enablePushNotifications = true;
  static const bool enableDarkMode = true;
  static const bool enableHapticFeedback = true;
  
  // Rate limiting
  static const int maxApiCallsPerMinute = 60;
  static const int maxSearchCallsPerMinute = 30;
  static const int maxLoginAttempts = 5;
  
  // Cache settings
  static const int maxCacheSize = 100;
  static const Duration cacheExpiryDuration = Duration(hours: 24);
  static const Duration backgroundFetchInterval = Duration(hours: 6);
  
  // Image settings
  static const double imageQuality = 0.8;
  static const int imageCacheSize = 100;
  static const Duration imageCacheExpiry = Duration(days: 7);
  
  // Performance settings
  static const int maxConcurrentRequests = 10;
  static const Duration requestTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 10);
  
  // Logging levels
  static const String logLevelDebug = 'debug';
  static const String logLevelInfo = 'info';
  static const String logLevelWarning = 'warning';
  static const String logLevelError = 'error';
  static const String logLevelFatal = 'fatal';
  
  // Environment
  static const String environmentDevelopment = 'development';
  static const String environmentStaging = 'staging';
  static const String environmentProduction = 'production';
  static const String environmentTesting = 'testing';
  
  // Build types
  static const String buildTypeDebug = 'debug';
  static const String buildTypeProfile = 'profile';
  static const String buildTypeRelease = 'release';
  
  // Platform specific
  static const String platformAndroid = 'android';
  static const String platformIOS = 'ios';
  static const String platformWeb = 'web';
  static const String platformWindows = 'windows';
  static const String platformMacOS = 'macos';
  static const String platformLinux = 'linux';
  
  // File paths
  static const String imagesPath = 'assets/images';
  static const String fontsPath = 'assets/fonts';
  static const String iconsPath = 'assets/icons';
  static const String dataPath = 'assets/data';
  
  // Default values
  static const String defaultLanguage = 'en';
  static const String defaultTheme = 'system';
  static const String defaultCountry = 'US';
  static const String defaultCurrency = 'USD';
  static const String defaultTimeZone = 'UTC';
  
  // Notification channels
  static const String notificationChannelGeneral = 'general';
  static const String notificationChannelReminders = 'reminders';
  static const String notificationChannelPromotions = 'promotions';
  
  // Deep link prefixes
  static const String deepLinkPrefix = 'thymovies://';
  static const String deepLinkBook = 'book';
  static const String deepLinkProfile = 'profile';
  static const String deepLinkSettings = 'settings';
  
  // Analytics events
  static const String analyticsEventAppOpen = 'app_open';
  static const String analyticsEventScreenView = 'screen_view';
  static const String analyticsEventUserAction = 'user_action';
  static const String analyticsEventPurchase = 'purchase';
  static const String analyticsEventError = 'error';
  
  // Custom dimensions
  static const String analyticsDimensionScreenName = 'screen_name';
  static const String analyticsDimensionUserId = 'user_id';
  static const String analyticsDimensionVersion = 'app_version';
  static const String analyticsDimensionPlatform = 'platform';
  
  // User properties
  static const String analyticsPropertyIsPremium = 'is_premium';
  static const String analyticsPropertyUserType = 'user_type';
  static const String analyticsPropertyRegistrationDate = 'registration_date';
  static const String analyticsPropertyLastActiveDate = 'last_active_date';
  
  // Security
  static const int maxLoginAttempts = 5;
  static const Duration lockoutDuration = Duration(minutes: 15);
  static const Duration sessionTimeout = Duration(hours: 24);
  static const int passwordMinLength = 8;
  static const int passwordMaxLength = 128;
  static const String passwordSpecialChars = r'!@#$%^&*()_+-=[]{}|;:<>?,./';
  
  // Performance thresholds
  static const double maxMemoryUsagePercent = 85.0;
  static const double minFrameRate = 30.0;
  static const Duration maxResponseTime = Duration(seconds: 10);
  static const int maxErrorRate = 5;
  
  // Feature flags
  static const String flagNewUI = 'new_ui_enabled';
  static const String flagAdvancedSearch = 'advanced_search_enabled';
  static const String flagOfflineMode = 'offline_mode_enabled';
  static const String flagBetaFeatures = 'beta_features_enabled';
  static const String flagExperimentalFeatures = 'experimental_features_enabled';
  static const String flagDebugMenu = 'debug_menu_enabled';
  static const String flagRemoteConfig = 'remote_config_enabled';
  static const String flagABTesting = 'ab_testing_enabled';
  static const String flagPushNotifications = 'push_notifications_enabled';
  static const String flagLocationServices = 'location_services_enabled';
  static const String flagCameraAccess = 'camera_access_enabled';
  static const String flagMicrophoneAccess = 'microphone_access_enabled';
  
  // Remote config keys
  static const String configMaintenanceMode = 'maintenance_mode';
  static const String configForceUpdate = 'force_update';
  static const String configMinSupportedVersion = 'min_supported_version';
  static const String configAnnouncementBanner = 'announcement_banner';
  static const String configFeatureFlags = 'feature_flags';
  static const String configApiEndpoints = 'api_endpoints';
  static const String configRateLimits = 'rate_limits';
  static const String configFeatureToggles = 'feature_toggles';
  
  // A/B test variants
  static const String abTestVariantControl = 'control';
  static const String abTestVariantA = 'variant_a';
  static const String abTestVariantB = 'variant_b';
  static const String abTestVariantC = 'variant_c';
  
  // A/B test names
  static const String abTestUIVariant = 'ui_variant';
  static const String abTestSearchAlgorithm = 'search_algorithm';
  static const String abTestOnboardingFlow = 'onboarding_flow';
  static const String abTestPricingDisplay = 'pricing_display';
  static const String abTestNotificationTiming = 'notification_timing';
  static const String abTestCacheStrategy = 'cache_strategy';
  
  // Rate limits
  static const String rateLimitApiCalls = 'api_calls_per_minute';
  static const String rateLimitSearchCalls = 'search_calls_per_minute';
  static const String rateLimitUploadCalls = 'upload_calls_per_minute';
  static const String rateLimitLoginAttempts = 'login_attempts_per_hour';
  
  // Error codes
  static const int errorCodeSuccess = 200;
  static const int errorCodeCreated = 201;
  static const int errorCodeBadRequest = 400;
  static const int errorCodeUnauthorized = 401;
  static const int errorCodeForbidden = 403;
  static const int errorCodeNotFound = 404;
  static const int errorCodeMethodNotAllowed = 405;
  static const int errorCodeConflict = 409;
  static const int errorCodeUnprocessableEntity = 422;
  static const int errorCodeTooManyRequests = 429;
  static const int errorCodeInternalServerError = 500;
  static const int errorCodeBadGateway = 502;
  static const int errorCodeServiceUnavailable = 503;
  static const int errorCodeGatewayTimeout = 504;
  
  // HTTP methods
  static const String httpMethodGet = 'GET';
  static const String httpMethodPost = 'POST';
  static const String httpMethodPut = 'PUT';
  static const String httpMethodPatch = 'PATCH';
  static const String httpMethodDelete = 'DELETE';
  static const String httpMethodHead = 'HEAD';
  static const String httpMethodOptions = 'OPTIONS';
  
  // Content types
  static const String contentTypeJson = 'application/json';
  static const String contentTypeForm = 'application/x-www-form-urlencoded';
  static const String contentTypeFormData = 'multipart/form-data';
  static const String contentTypeText = 'text/plain';
  static const String contentTypeHtml = 'text/html';
  static const String contentTypeXml = 'application/xml';
  
  // Headers
  static const String headerContentType = 'Content-Type';
  static const String headerAuthorization = 'Authorization';
  static const String headerAccept = 'Accept';
  static const String headerUserAgent = 'User-Agent';
  static const String headerXApiKey = 'X-API-Key';
  static const String headerXClientVersion = 'X-Client-Version';
  static const String headerXPlatform = 'X-Platform';
  
  // Status codes
  static const Map<int, String> statusMessages = {
    200: 'OK',
    201: 'Created',
    400: 'Bad Request',
    401: 'Unauthorized',
    403: 'Forbidden',
    404: 'Not Found',
    405: 'Method Not Allowed',
    409: 'Conflict',
    422: 'Unprocessable Entity',
    429: 'Too Many Requests',
    500: 'Internal Server Error',
    502: 'Bad Gateway',
    503: 'Service Unavailable',
    504: 'Gateway Timeout',
  };
  
  // Private constructor to prevent instantiation
  AppConstants._();
}
