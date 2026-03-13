/// Utility library exports
/// 
/// This file exports all utility modules for easy importing

// Core utilities
export 'constants.dart';
export 'extensions.dart';
export 'validators.dart';
export 'formatters.dart';
export 'logger.dart';
export 'helpers.dart';
export 'crypto.dart';
export 'math_utils.dart';

/// Utility classes for easy access
class AppUtils {
  /// Get all utility classes
  static get constants => AppConstants;
  static get validators => Validators;
  static get formatters => Formatters;
  static get logger => logger;
  static get helpers => Helpers;
  static get crypto => CryptoUtils;
  static get math => MathUtils;
}

/// Common utility functions
class CommonUtils {
  /// Generate random ID
  static String generateId() {
    return Helpers.generateUUID();
  }

  /// Validate email
  static bool isValidEmail(String email) {
    return Validators.validateEmail(email) == null;
  }

  /// Format currency
  static String formatCurrency(double amount, {String symbol = '\$'}) {
    return Formatters.formatCurrency(amount, symbol: symbol);
  }

  /// Log debug message
  static Future<void> debug(String message, {String? tag}) async {
    await logger.debug(message, tag: tag);
  }

  /// Log info message
  static Future<void> info(String message, {String? tag}) async {
    await logger.info(message, tag: tag);
  }

  /// Log error message
  static Future<void> error(String message, {Object? error, StackTrace? stackTrace}) async {
    await logger.error(message, error: error, stackTrace: stackTrace);
  }

  /// Generate secure password
  static String generatePassword({int length = 12}) {
    return CryptoUtils.generatePassword(length: length);
  }

  /// Calculate percentage
  static double calculatePercentage(double value, double total) {
    return Helpers.calculatePercentage(value, total);
  }

  /// Format date
  static String formatDate(DateTime date, {String format = 'dd/MM/yyyy'}) {
    return Formatters.formatDate(date, format: format);
  }

  /// Check if string is empty
  static bool isEmpty(String? value) {
    return value == null || value.isEmpty;
  }

  /// Check if string is not empty
  static bool isNotEmpty(String? value) {
    return !isEmpty(value);
  }

  /// Capitalize first letter
  static String capitalize(String text) {
    return text.capitalizeFirst();
  }

  /// Truncate text
  static String truncate(String text, int maxLength, {String suffix = '...'}) {
    return Formatters.formatText(text, maxLength: maxLength, suffix: suffix);
  }

  /// Calculate age
  static int calculateAge(DateTime birthdate) {
    return Helpers.calculateAge(birthdate);
  }

  /// Generate hash
  static String generateHash(String input) {
    return CryptoUtils.sha256(input);
  }

  /// Base64 encode
  static String base64Encode(String input) {
    return CryptoUtils.base64Encode(input);
  }

  /// Base64 decode
  static String base64Decode(String input) {
    return CryptoUtils.base64Decode(input);
  }

  /// URL encode
  static String urlEncode(String input) {
    return CryptoUtils.urlEncode(input);
  }

  /// URL decode
  static String urlDecode(String input) {
    return CryptoUtils.urlDecode(input);
  }

  /// Generate random string
  static String generateRandomString({
    int length = 16,
    bool includeUppercase = true,
    bool includeLowercase = true,
    bool includeNumbers = true,
    bool includeSpecialChars = false,
  }) {
    return CryptoUtils.generateRandomString(
      length: length,
      includeUppercase: includeUppercase,
      includeLowercase: includeLowercase,
      includeNumbers: includeNumbers,
      includeSpecialChars: includeSpecialChars,
    );
  }

  /// Generate OTP
  static String generateOTP({int length = 6, bool includeLetters = false}) {
    return CryptoUtils.generateOTP(length: length, includeLetters: includeLetters);
  }

  /// Check password strength
  static PasswordStrength checkPasswordStrength(String password) {
    return CryptoUtils.checkPasswordStrength(password);
  }

  /// Validate password
  static bool validatePassword(String password) {
    return CryptoUtils.validatePassword(password);
  }

  /// Calculate mean
  static double mean(List<double> values) {
    return MathUtils.mean(values);
  }

  /// Calculate median
  static double median(List<double> values) {
    return MathUtils.median(values);
  }

  /// Calculate standard deviation
  static double standardDeviation(List<double> values) {
    return MathUtils.standardDeviation(values);
  }

  /// Calculate correlation
  static double correlation(List<double> x, List<double> y) {
    return MathUtils.correlation(x, y);
  }

  /// Linear regression
  static LinearRegressionResult linearRegression(List<double> x, List<double> y) {
    return MathUtils.linearRegression(x, y);
  }

  /// Calculate distance
  static double distance(double x1, double y1, double x2, double y2) {
    return MathUtils.distance(x1, y1, x2, y2);
  }

  /// Normalize angle
  static double normalizeAngle(double angle) {
    return MathUtils.normalizeAngle(angle);
  }

  /// Convert degrees to radians
  static double degreesToRadians(double degrees) {
    return MathUtils.degreesToRadians(degrees);
  }

  /// Convert radians to degrees
  static double radiansToDegrees(double radians) {
    return MathUtils.radiansToDegrees(radians);
  }

  /// Interpolate between values
  static double interpolate(double start, double end, double t) {
    return MathUtils.interpolate(start, end, t);
  }

  /// Clamp value
  static double clamp(double value, double min, double max) {
    return MathUtils.clamp(value, min, max);
  }

  /// Round to decimal places
  static double roundToDecimal(double value, int decimalPlaces) {
    return MathUtils.roundToDecimalPlaces(value, decimalPlaces);
  }

  /// Check if number is prime
  static bool isPrime(int n) {
    return MathUtils.isPrime(n);
  }

  /// Calculate factorial
  static int factorial(int n) {
    return MathUtils.factorial(n);
  }

  /// Calculate GCD
  static int gcd(int a, int b) {
    return MathUtils.gcd(a, b);
  }

  /// Calculate LCM
  static int lcm(int a, int b) {
    return MathUtils.lcm(a, b);
  }

  /// Generate Fibonacci number
  static int fibonacci(int n) {
    return MathUtils.fibonacci(n);
  }

  /// Generate prime numbers
  static List<int> generatePrimes(int n) {
    return MathUtils.generatePrimes(n);
  }

  /// Calculate binomial coefficient
  static int binomialCoefficient(int n, int k) {
    return MathUtils.binomialCoefficient(n, k);
  }

  /// Calculate nth root
  static double nthRoot(double x, int n) {
    return MathUtils.nthRoot(x, n);
  }

  /// Calculate logarithm
  static double log(double x, double base) {
    return MathUtils.log(x, base);
  }

  /// Calculate natural logarithm
  static double ln(double x) {
    return MathUtils.ln(x);
  }

  /// Calculate base-10 logarithm
  static double log10(double x) {
    return MathUtils.log10(x);
  }

  /// Calculate base-2 logarithm
  static double log2(double x) {
    return MathUtils.log2(x);
  }

  /// Calculate exponential
  static double exp(double x) {
    return MathUtils.exp(x);
  }

  /// Calculate power
  static double power(double base, int exponent) {
    return MathUtils.power(base, exponent);
  }

  /// Calculate absolute value
  static double abs(double value) {
    return value.abs();
  }

  /// Calculate minimum
  static double min(double a, double b) {
    return math.min(a, b);
  }

  /// Calculate maximum
  static double max(double a, double b) {
    return math.max(a, b);
  }

  /// Calculate square root
  static double sqrt(double value) {
    return math.sqrt(value);
  }

  /// Calculate sine
  static double sin(double radians) {
    return math.sin(radians);
  }

  /// Calculate cosine
  static double cos(double radians) {
    return math.cos(radians);
  }

  /// Calculate tangent
  static double tan(double radians) {
    return math.tan(radians);
  }

  /// Calculate arcsine
  static double asin(double value) {
    return math.asin(value);
  }

  /// Calculate arccosine
  static double acos(double value) {
    return math.acos(value);
  }

  /// Calculate arctangent
  static double atan(double value) {
    return math.atan(value);
  }

  /// Calculate hyperbolic sine
  static double sinh(double x) {
    return MathUtils.sinh(x);
  }

  /// Calculate hyperbolic cosine
  static double cosh(double x) {
    return MathUtils.cosh(x);
  }

  /// Calculate hyperbolic tangent
  static double tanh(double x) {
    return MathUtils.tanh(x);
  }

  /// Calculate area of circle
  static double circleArea(double radius) {
    return MathUtils.circleArea(radius);
  }

  /// Calculate circumference of circle
  static double circleCircumference(double radius) {
    return MathUtils.circleCircumference(radius);
  }

  /// Calculate area of triangle
  static double triangleArea(double base, double height) {
    return MathUtils.triangleArea(base, height);
  }

  /// Calculate area of rectangle
  static double rectangleArea(double width, double height) {
    return MathUtils.rectangleArea(width, height);
  }

  /// Calculate volume of sphere
  static double sphereVolume(double radius) {
    return MathUtils.sphereVolume(radius);
  }

  /// Calculate volume of cylinder
  static double cylinderVolume(double radius, double height) {
    return MathUtils.cylinderVolume(radius, height);
  }

  /// Calculate volume of cone
  static double coneVolume(double radius, double height) {
    return MathUtils.coneVolume(radius, height);
  }

  /// Calculate volume of cube
  static double cubeVolume(double side) {
    return MathUtils.cubeVolume(side);
  }

  /// Format file size
  static String formatFileSize(int bytes, {int decimalDigits = 2}) {
    return Formatters.formatFileSize(bytes, decimalDigits: decimalDigits);
  }

  /// Format duration
  static String formatDuration(Duration duration, {bool showSeconds = true}) {
    return Formatters.formatDuration(duration, showSeconds: showSeconds);
  }

  /// Format percentage
  static String formatPercentage(double value, {int decimalDigits = 1}) {
    return Formatters.formatPercentage(value, decimalDigits: decimalDigits);
  }

  /// Format phone number
  static String formatPhoneNumber(String phoneNumber, {String countryCode = '+1'}) {
    return Formatters.formatPhoneNumber(phoneNumber, countryCode: countryCode);
  }

  /// Format credit card
  static String formatCreditCard(String cardNumber, {bool maskDigits = false}) {
    return Formatters.formatCreditCard(cardNumber, maskDigits: maskDigits);
  }

  /// Format relative time
  static String formatRelativeTime(DateTime date) {
    return Formatters.formatRelativeTime(date);
  }

  /// Format rating
  static String formatRating(double rating, {int maxRating = 5}) {
    return Formatters.formatRating(rating, maxRating: maxRating);
  }

  /// Format progress
  static String formatProgress(double progress, {int decimalDigits = 1}) {
    return Formatters.formatProgress(progress, decimalDigits: decimalDigits);
  }

  /// Format ordinal number
  static String formatOrdinal(int number) {
    return Formatters.formatOrdinal(number);
  }

  /// Format Roman numeral
  static String formatRomanNumeral(int number) {
    return Formatters.formatRomanNumeral(number);
  }

  /// Format scientific notation
  static String formatScientific(double number, {int decimalDigits = 2}) {
    return Formatters.formatScientific(number, decimalDigits: decimalDigits);
  }

  /// Format binary
  static String formatBinary(int number) {
    return Formatters.formatBinary(number);
  }

  /// Format hexadecimal
  static String formatHexadecimal(int number, {bool prefix = true}) {
    return Formatters.formatHexadecimal(number, prefix: prefix);
  }

  /// Format octal
  static String formatOctal(int number, {bool prefix = true}) {
    return Formatters.formatOctal(number, prefix: prefix);
  }

  /// Create debounced function
  static Function createDebouncedFunction(Function function, Duration delay) {
    return Helpers.createDebouncedFunction(function, delay);
  }

  /// Create throttled function
  static Function createThrottledFunction(Function function, Duration interval) {
    return Helpers.createThrottledFunction(function, interval);
  }

  /// Create memoized function
  static T Function<T>() createMemoizedFunction<T>(T Function() function) {
    return Helpers.createMemoizedFunction(function);
  }

  /// Retry function with backoff
  static Future<T> retryWithBackoff<T>(
    Future<T> Function() function, {
    int maxRetries = 3,
    Duration initialDelay = const Duration(seconds: 1),
  }) {
    return Helpers.retryWithBackoff(
      function,
      maxRetries: maxRetries,
      initialDelay: initialDelay,
    );
  }

  /// Wait for condition
  static Future<bool> waitForCondition(
    bool Function() condition, {
    Duration timeout = const Duration(seconds: 30),
  }) {
    return Helpers.waitForCondition(condition, timeout: timeout);
  }

  /// Timeout for future
  static Future<T> timeout<T>(
    Future<T> future, {
    Duration timeout = const Duration(seconds: 30),
    T? defaultValue,
  }) {
    return Helpers.timeout(future, timeout: timeout, defaultValue: defaultValue);
  }

  /// Batch process items
  static Future<List<R>> batchProcess<T, R>(
    List<T> items,
    Future<R> Function(T) processor, {
    int batchSize = 10,
  }) {
    return Helpers.batchProcess(items, processor, batchSize: batchSize);
  }

  /// Measure execution time
  static Future<T> measureTime<T>(
    String operation,
    Future<T> Function() function, {
    String? tag,
  }) {
    return LoggerUtils.measureTime(operation, function, tag: tag);
  }

  /// Measure execution time (synchronous)
  static T measureTimeSync<T>(
    String operation,
    T Function() function, {
    String? tag,
  }) {
    return LoggerUtils.measureTimeSync(operation, function, tag: tag);
  }

  /// Log function entry and exit
  static Future<T> logFunction<T>(
    String functionName,
    Future<T> Function() function, {
    String? tag,
  }) {
    return LoggerUtils.logFunction(functionName, function, tag: tag);
  }

  /// Log function entry and exit (synchronous)
  static T logFunctionSync<T>(
    String functionName,
    T Function() function, {
    String? tag,
  }) {
    return LoggerUtils.logFunctionSync(functionName, function, tag: tag);
  }

  /// Log network request
  static Future<T> logNetworkRequest<T>(
    String method,
    String url,
    Future<T> Function() requestFunction, {
    Map<String, dynamic>? requestData,
  }) {
    return LoggerUtils.logNetworkRequest(method, url, requestFunction, requestData: requestData);
  }

  /// Log user action
  static Future<void> logUserAction(String action, {Map<String, dynamic>? data}) {
    return LoggerUtils.logUserAction(action, data: data);
  }

  /// Log performance metrics
  static Future<void> logPerformanceMetrics(Map<String, dynamic> metrics) {
    return LoggerUtils.logPerformanceMetrics(metrics);
  }

  /// Log memory usage
  static Future<void> logMemoryUsage() {
    return LoggerUtils.logMemoryUsage();
  }

  /// Log app lifecycle event
  static Future<void> logAppLifecycleEvent(String event, {Map<String, dynamic>? data}) {
    return LoggerUtils.logAppLifecycleEvent(event, data: data);
  }

  /// Create context logger
  static ContextLogger createContextLogger(String context) {
    return LoggerUtils.createContextLogger(context);
  }

  /// Create rate limiter
  static RateLimiter createRateLimiter({
    int maxRequests = 10,
    Duration window = const Duration(seconds: 1),
  }) {
    return Helpers.createRateLimiter(maxRequests: maxRequests, window: window);
  }

  /// Create circuit breaker
  static CircuitBreaker createCircuitBreaker({
    int failureThreshold = 5,
    Duration recoveryTimeout = const Duration(seconds: 60),
    Duration timeout = const Duration(seconds: 30),
  }) {
    return Helpers.createCircuitBreaker(
      failureThreshold: failureThreshold,
      recoveryTimeout: recoveryTimeout,
      timeout: timeout,
    );
  }

  /// Create cache
  static Cache<K, V> createCache<K, V>({
    int maxSize = 100,
    Duration ttl = const Duration(minutes: 5),
  }) {
    return Helpers.createCache<K, V>(maxSize: maxSize, ttl: ttl);
  }

  /// Create queue
  static Queue<T> createQueue<T>() {
    return Helpers.createQueue<T>();
  }

  /// Create stack
  static Stack<T> createStack<T>() {
    return Helpers.createStack<T>();
  }

  /// Create priority queue
  static PriorityQueue<T> createPriorityQueue<T>({
    required int Function(T, T) compare,
  }) {
    return Helpers.createPriorityQueue<T>(compare: compare);
  }

  /// Generate development secrets
  static Map<String, String> generateDevSecrets() {
    return SecureDevUtils.generateDevSecrets();
  }

  /// Generate test data
  static Map<String, dynamic> generateTestData() {
    return SecureDevUtils.generateTestData();
  }

  /// Generate environment configuration
  static Map<String, String> generateEnvironmentConfig() {
    return SecureDevUtils.generateEnvironmentConfig();
  }

  /// Generate secure headers
  static Map<String, String> generateSecureHeaders() {
    return SecureDevUtils.generateSecureHeaders();
  }

  /// Generate CORS configuration
  static Map<String, dynamic> generateCORSConfig() {
    return SecureDevUtils.generateCORSConfig();
  }

  /// Generate rate limiting configuration
  static Map<String, dynamic> generateRateLimitConfig() {
    return SecureDevUtils.generateRateLimitConfig();
  }

  /// Generate security configuration
  static Map<String, dynamic> generateSecurityConfig() {
    return SecureDevUtils.generateSecurityConfig();
  }

  /// Generate logging configuration
  static Map<String, dynamic> generateLoggingConfig() {
    return SecureDevUtils.generateLoggingConfig();
  }

  /// Generate monitoring configuration
  static Map<String, dynamic> generateMonitoringConfig() {
    return SecureDevUtils.generateMonitoringConfig();
  }

  /// Generate backup configuration
  static Map<String, dynamic> generateBackupConfig() {
    return SecureDevUtils.generateBackupConfig();
  }

  /// Generate deployment configuration
  static Map<String, dynamic> generateDeploymentConfig() {
    return SecureDevUtils.generateDeploymentConfig();
  }

  /// Get app constants
  static Map<String, dynamic> getAppConstants() {
    return {
      'appName': AppConstants.appName,
      'appVersion': AppConstants.appVersion,
      'apiBaseUrl': AppConstants.apiBaseUrl,
      'defaultPageSize': AppConstants.defaultPageSize,
      'minPasswordLength': AppConstants.minPasswordLength,
      'maxImageSizeBytes': AppConstants.maxImageSizeBytes,
    };
  }

  /// Get validation rules
  static Map<String, List<ValidationRule>> getValidationRules() {
    return {
      'email': PrebuiltValidators.emailValidator().rules,
      'password': PrebuiltValidators.passwordValidator().rules,
      'username': PrebuiltValidators.usernameValidator().rules,
      'phone': PrebuiltValidators.phoneValidator().rules,
      'name': PrebuiltValidators.nameValidator().rules,
      'url': PrebuiltValidators.urlValidator().rules,
      'number': PrebuiltValidators.numberValidator().rules,
      'age': PrebuiltValidators.ageValidator().rules,
      'date': PrebuiltValidators.dateValidator().rules,
      'creditCard': PrebuiltValidators.creditCardValidator().rules,
      'cvv': PrebuiltValidators.cvvValidator().rules,
      'expirationDate': PrebuiltValidators.expirationDateValidator().rules,
      'required': PrebuiltValidators.requiredValidator().rules,
    };
  }

  /// Validate field with rules
  static String? validateField(String value, List<ValidationRule> rules) {
    return Validators.validateFormField(value, rules);
  }

  /// Create form field validator
  static FormFieldValidator createFormFieldValidator(List<ValidationRule> rules) {
    return FormFieldValidator(rules);
  }

  /// Get password strength message
  static String getPasswordStrengthMessage(PasswordStrength strength) {
    return Validators.getPasswordStrengthMessage(strength);
  }

  /// Get password strength color
  static Color getPasswordStrengthColor(PasswordStrength strength) {
    return Validators.getPasswordStrengthColor(strength);
  }

  /// Format temperature
  static String formatTemperature(
    double temperature, {
    TemperatureUnit unit = TemperatureUnit.celsius,
    int decimalDigits = 1,
  }) {
    return Formatters.formatTemperature(
      temperature,
      unit: unit,
      decimalDigits: decimalDigits,
    );
  }

  /// Format weight
  static String formatWeight(
    double weight, {
    WeightUnit unit = WeightUnit.kilograms,
    int decimalDigits = 2,
  }) {
    return Formatters.formatWeight(weight, unit: unit, decimalDigits: decimalDigits);
  }

  /// Format distance
  static String formatDistance(
    double distance, {
    DistanceUnit unit = DistanceUnit.kilometers,
    int decimalDigits = 2,
  }) {
    return Formatters.formatDistance(distance, unit: unit, decimalDigits: decimalDigits);
  }

  /// Format speed
  static String formatSpeed(
    double speed, {
    SpeedUnit unit = SpeedUnit.kilometersPerHour,
    int decimalDigits = 1,
  }) {
    return Formatters.formatSpeed(speed, unit: unit, decimalDigits: decimalDigits);
  }

  /// Format address
  static String formatAddress({
    String? street,
    String? city,
    String? state,
    String? zipCode,
    String? country,
  }) {
    return Formatters.formatAddress(
      street: street,
      city: city,
      state: state,
      zipCode: zipCode,
      country: country,
    );
  }

  /// Format name
  static String formatName(
    String firstName,
    String lastName, {
    String? middleName,
    String? title,
    String? suffix,
  }) {
    return Formatters.formatName(
      firstName,
      lastName,
      middleName: middleName,
      title: title,
      suffix: suffix,
    );
  }

  /// Format list
  static String formatList(
    List<String> items, {
    String separator = ', ',
    String lastSeparator = ' and ',
    bool useOxfordComma = true,
  }) {
    return Formatters.formatList(
      items,
      separator: separator,
      lastSeparator: lastSeparator,
      useOxfordComma: useOxfordComma,
    );
  }

  /// Format range
  static String formatRange(dynamic start, dynamic end, {
    String separator = ' - ',
    bool showBoth = true,
  }) {
    return Formatters.formatRange(start, end, separator: separator, showBoth: showBoth);
  }

  /// Format ratio
  static String formatRatio(int numerator, int denominator, {
    String separator = ':',
    bool simplify = true,
  }) {
    return Formatters.formatRatio(numerator, denominator, separator: separator, simplify: simplify);
  }

  /// Calculate distance between coordinates
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2, {
    DistanceUnit unit = DistanceUnit.kilometers,
  }) {
    return Helpers.calculateDistance(lat1, lon1, lat2, lon2, unit: unit);
  }

  /// Calculate bearing between coordinates
  static double calculateBearing(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    return Helpers.calculateBearing(lat1, lon1, lat2, lon2);
  }

  /// Calculate midpoint between coordinates
  static (double lat, double lon) calculateMidpoint(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    return Helpers.calculateMidpoint(lat1, lon1, lat2, lon2);
  }

  /// Check if point is within radius
  static bool isWithinRadius(
    double centerLat,
    double centerLon,
    double pointLat,
    double pointLon,
    double radius, {
    DistanceUnit unit = DistanceUnit.kilometers,
  }) {
    return Helpers.isWithinRadius(
      centerLat,
      centerLon,
      pointLat,
      pointLon,
      radius,
      unit: unit,
    );
  }

  /// Generate random coordinate
  static (double lat, double lon) generateRandomCoordinate(
    double centerLat,
    double centerLon,
    double radius, {
    DistanceUnit unit = DistanceUnit.kilometers,
  }) {
    return Helpers.generateRandomCoordinate(centerLat, centerLon, radius, unit: unit);
  }

  /// Calculate polygon area
  static double calculatePolygonArea(List<List<double>> coordinates) {
    return Helpers.calculatePolygonArea(coordinates);
  }

  /// Calculate polygon perimeter
  static double calculatePolygonPerimeter(List<List<double>> coordinates) {
    return Helpers.calculatePolygonPerimeter(coordinates);
  }

  /// Check if point is inside polygon
  static bool isPointInPolygon(
    double pointX,
    double pointY,
    List<List<double>> polygon,
  ) {
    return Helpers.isPointInPolygon(pointX, pointY, polygon);
  }

  /// Calculate standard deviation
  static double calculateStandardDeviation(List<double> values) {
    return Helpers.calculateStandardDeviation(values);
  }

  /// Calculate median
  static double calculateMedian(List<double> values) {
    return Helpers.calculateMedian(values);
  }

  /// Calculate mode
  static List<double> calculateMode(List<double> values) {
    return Helpers.calculateMode(values);
  }

  /// Calculate percentile
  static double calculatePercentile(List<double> values, double percentile) {
    return Helpers.calculatePercentile(values, percentile);
  }

  /// Calculate correlation coefficient
  static double calculateCorrelation(List<double> x, List<double> y) {
    return Helpers.calculateCorrelation(x, y);
  }

  /// Calculate linear regression
  static LinearRegressionResult calculateLinearRegression(List<double> x, List<double> y) {
    return Helpers.calculateLinearRegression(x, y);
  }

  /// Calculate compound interest
  static double calculateCompoundInterest({
    required double principal,
    required double rate,
    required int periods,
    double? additionalContribution,
  }) {
    return Helpers.calculateCompoundInterest(
      principal: principal,
      rate: rate,
      periods: periods,
      additionalContribution: additionalContribution,
    );
  }

  /// Calculate loan payment
  static double calculateLoanPayment({
    required double principal,
    required double annualRate,
    required int years,
  }) {
    return Helpers.calculateLoanPayment(
      principal: principal,
      annualRate: annualRate,
      years: years,
    );
  }

  /// Calculate BMI
  static double calculateBMI({
    required double weightKg,
    required double heightCm,
  }) {
    return Helpers.calculateBMI(weightKg: weightKg, heightCm: heightCm);
  }

  /// Get BMI category
  static String getBMICategory(double bmi) {
    return Helpers.getBMICategory(bmi);
  }

  /// Calculate days between dates
  static int calculateDaysBetween(DateTime start, DateTime end) {
    return Helpers.calculateDaysBetween(start, end);
  }

  /// Calculate business days between dates
  static int calculateBusinessDaysBetween(DateTime start, DateTime end) {
    return Helpers.calculateBusinessDaysBetween(start, end);
  }

  /// Check if date is weekend
  static bool isWeekend(DateTime date) {
    return Helpers.isWeekend(date);
  }

  /// Check if date is weekday
  static bool isWeekday(DateTime date) {
    return Helpers.isWeekday(date);
  }

  /// Get next weekday
  static DateTime getNextWeekday(DateTime date) {
    return Helpers.getNextWeekday(date);
  }

  /// Get previous weekday
  static DateTime getPreviousWeekday(DateTime date) {
    return Helpers.getPreviousWeekday(date);
  }

  /// Get start of week
  static DateTime getStartOfWeek(DateTime date) {
    return Helpers.getStartOfWeek(date);
  }

  /// Get end of week
  static DateTime getEndOfWeek(DateTime date) {
    return Helpers.getEndOfWeek(date);
  }

  /// Get start of month
  static DateTime getStartOfMonth(DateTime date) {
    return Helpers.getStartOfMonth(date);
  }

  /// Get end of month
  static DateTime getEndOfMonth(DateTime date) {
    return Helpers.getEndOfMonth(date);
  }

  /// Get start of quarter
  static DateTime getStartOfQuarter(DateTime date) {
    return Helpers.getStartOfQuarter(date);
  }

  /// Get end of quarter
  static DateTime getEndOfQuarter(DateTime date) {
    return Helpers.getEndOfQuarter(date);
  }

  /// Get start of year
  static DateTime getStartOfYear(DateTime date) {
    return Helpers.getStartOfYear(date);
  }

  /// Get end of year
  static DateTime getEndOfYear(DateTime date) {
    return Helpers.getEndOfYear(date);
  }

  /// Add business days
  static DateTime addBusinessDays(DateTime date, int days) {
    return Helpers.addBusinessDays(date, days);
  }

  /// Get zodiac sign
  static String getZodiacSign(DateTime date) {
    return Helpers.getZodiacSign(date);
  }

  /// Get Chinese zodiac sign
  static String getChineseZodiacSign(DateTime date) {
    return Helpers.getChineseZodiacSign(date);
  }

  /// Generate random number
  static int generateRandomNumber({int min = 0, int max = 100}) {
    return Helpers.generateRandomNumber(min: min, max: max);
  }

  /// Generate random double
  static double generateRandomDouble({
    double min = 0.0,
    double max = 1.0,
    int decimalPlaces = 2,
  }) {
    return Helpers.generateRandomDouble(min: min, max: max, decimalPlaces: decimalPlaces);
  }

  /// Generate UUID
  static String generateUUID() {
    return Helpers.generateUUID();
  }

  /// Generate timestamp
  static String generateTimestamp({bool includeMilliseconds = false}) {
    return Helpers.generateTimestamp(includeMilliseconds: includeMilliseconds);
  }

  /// Calculate hash
  static int calculateHash(String input) {
    return Helpers.calculateHash(input);
  }

  /// Calculate checksum
  static int calculateChecksum(String input) {
    return Helpers.calculateChecksum(input);
  }

  /// Verify checksum
  static bool verifyChecksum(String input, int checksum) {
    return Helpers.verifyChecksum(input, checksum);
  }

  /// Calculate percentage change
  static double calculatePercentageChange(double oldValue, double newValue) {
    return Helpers.calculatePercentageChange(oldValue, newValue);
  }

  /// Get all utility information
  static Map<String, dynamic> getUtilityInfo() {
    return {
      'constants': getAppConstants(),
      'validationRules': getValidationRules(),
      'passwordStrengthLevels': PasswordStrength.values.map((e) => e.name).toList(),
      'temperatureUnits': TemperatureUnit.values.map((e) => e.name).toList(),
      'weightUnits': WeightUnit.values.map((e) => e.name).toList(),
      'distanceUnits': DistanceUnit.values.map((e) => e.name).toList(),
      'speedUnits': SpeedUnit.values.map((e) => e.name).toList(),
      'textCapitalizationTypes': TextCapitalizationType.values.map((e) => e.name).toList(),
      'logLevels': LogLevel.values.map((e) => e.name).toList(),
      'circuitBreakerStates': CircuitBreakerState.values.map((e) => e.name).toList(),
    };
  }

  /// Initialize all utilities
  static Future<void> initialize() async {
    await logger.initialize();
    await logger.info('All utilities initialized');
  }

  /// Dispose all utilities
  static Future<void> dispose() async {
    await logger.dispose();
  }
}

/// Re-export commonly used types for convenience
export 'dart:math' show math;
export 'package:flutter/material.dart' show Color, Duration, DateTime;
