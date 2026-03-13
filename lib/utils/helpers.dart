import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// General utility helpers
/// 
/// This file provides various helper functions for common tasks
/// including string manipulation, date utilities, math helpers, etc.

class Helpers {
  // Private constructor to prevent instantiation
  Helpers._();

  /// Generate random string
  static String generateRandomString({
    int length = 10,
    bool includeNumbers = true,
    bool includeUppercase = true,
    bool includeLowercase = true,
    bool includeSpecialChars = false,
    String? customChars,
  }) {
    String chars = '';
    
    if (includeLowercase) chars += 'abcdefghijklmnopqrstuvwxyz';
    if (includeUppercase) chars += 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    if (includeNumbers) chars += '0123456789';
    if (includeSpecialChars) chars += '!@#$%^&*()_+-=[]{}|;:<>?,./';
    if (customChars != null) chars += customChars;
    
    if (chars.isEmpty) {
      throw ArgumentError('At least one character set must be included');
    }
    
    final random = math.Random();
    return String.fromCharCodes(
      Iterable.generate(length, (index) => chars.codeUnitAt(random.nextInt(chars.length))),
    );
  }

  /// Generate random number
  static int generateRandomNumber({
    int min = 0,
    int max = 100,
  }) {
    final random = math.Random();
    return min + random.nextInt(max - min + 1);
  }

  /// Generate random double
  static double generateRandomDouble({
    double min = 0.0,
    double max = 1.0,
    int decimalPlaces = 2,
  }) {
    final random = math.Random();
    final value = min + random.nextDouble() * (max - min);
    return double.parse(value.toStringAsFixed(decimalPlaces));
  }

  /// Generate UUID v4
  static String generateUUID() {
    final random = math.Random();
    final bytes = Uint8List(16);
    
    for (int i = 0; i < 16; i++) {
      bytes[i] = random.nextInt(256);
    }
    
    // Set version bits to 0100 for UUID v4
    bytes[6] = (bytes[6] & 0x0F) | 0x40;
    
    // Set variant bits to 10xxxxxx
    bytes[8] = (bytes[8] & 0x3F) | 0x80;
    
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join('');
    
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  /// Generate timestamp
  static String generateTimestamp({bool includeMilliseconds = false}) {
    final now = DateTime.now();
    if (includeMilliseconds) {
      return now.millisecondsSinceEpoch.toString();
    } else {
      return now.toIso8601String();
    }
  }

  /// Calculate hash of a string
  static int calculateHash(String input) {
    int hash = 0;
    for (int i = 0; i < input.length; i++) {
      hash = 31 * hash + input.codeUnitAt(i);
    }
    return hash;
  }

  /// Calculate checksum
  static int calculateChecksum(String input) {
    int sum = 0;
    for (int i = 0; i < input.length; i++) {
      sum += input.codeUnitAt(i);
    }
    return sum % 256;
  }

  /// Validate checksum
  static bool validateChecksum(String input, int checksum) {
    return calculateChecksum(input) == checksum;
  }

  /// Calculate percentage
  static double calculatePercentage(double value, double total) {
    if (total == 0) return 0.0;
    return (value / total) * 100;
  }

  /// Calculate percentage change
  static double calculatePercentageChange(double oldValue, double newValue) {
    if (oldValue == 0) return newValue > 0 ? double.infinity : 0.0;
    return ((newValue - oldValue) / oldValue) * 100;
  }

  /// Calculate compound interest
  static double calculateCompoundInterest({
    required double principal,
    required double rate,
    required int periods,
    double? additionalContribution,
  }) {
    double amount = principal;
    
    for (int i = 0; i < periods; i++) {
      amount = amount * (1 + rate);
      if (additionalContribution != null) {
        amount += additionalContribution;
      }
    }
    
    return amount;
  }

  /// Calculate loan payment
  static double calculateLoanPayment({
    required double principal,
    required double annualRate,
    required int years,
  }) {
    final monthlyRate = annualRate / 12;
    final months = years * 12;
    
    if (monthlyRate == 0) {
      return principal / months;
    }
    
    return principal * (monthlyRate * math.pow(1 + monthlyRate, months)) / 
           (math.pow(1 + monthlyRate, months) - 1);
  }

  /// Calculate BMI
  static double calculateBMI({
    required double weightKg,
    required double heightCm,
  }) {
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  /// Get BMI category
  static String getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal weight';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  /// Calculate age from birthdate
  static int calculateAge(DateTime birthdate) {
    final now = DateTime.now();
    int age = now.year - birthdate.year;
    if (now.month < birthdate.month || 
        (now.month == birthdate.month && now.day < birthdate.day)) {
      age--;
    }
    return age;
  }

  /// Calculate days between dates
  static int calculateDaysBetween(DateTime start, DateTime end) {
    return end.difference(start).inDays;
  }

  /// Calculate business days between dates
  static int calculateBusinessDaysBetween(DateTime start, DateTime end) {
    int businessDays = 0;
    DateTime current = start;
    
    while (current.isBefore(end) || current.isAtSameMomentAs(end)) {
      if (current.weekday >= DateTime.monday && current.weekday <= DateTime.friday) {
        businessDays++;
      }
      current = current.add(const Duration(days: 1));
    }
    
    return businessDays;
  }

  /// Check if date is weekend
  static bool isWeekend(DateTime date) {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }

  /// Check if date is weekday
  static bool isWeekday(DateTime date) {
    return !isWeekend(date);
  }

  /// Get next weekday
  static DateTime getNextWeekday(DateTime date) {
    DateTime next = date.add(const Duration(days: 1));
    while (isWeekend(next)) {
      next = next.add(const Duration(days: 1));
    }
    return next;
  }

  /// Get previous weekday
  static DateTime getPreviousWeekday(DateTime date) {
    DateTime previous = date.subtract(const Duration(days: 1));
    while (isWeekend(previous)) {
      previous = previous.subtract(const Duration(days: 1));
    }
    return previous;
  }

  /// Get start of week
  static DateTime getStartOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - DateTime.monday));
  }

  /// Get end of week
  static DateTime getEndOfWeek(DateTime date) {
    return getStartOfWeek(date).add(const Duration(days: 6));
  }

  /// Get start of month
  static DateTime getStartOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  /// Get end of month
  static DateTime getEndOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0, 23, 59, 59);
  }

  /// Get start of quarter
  static DateTime getStartOfQuarter(DateTime date) {
    final quarter = ((date.month - 1) ~/ 3) + 1;
    final startMonth = (quarter - 1) * 3 + 1;
    return DateTime(date.year, startMonth, 1);
  }

  /// Get end of quarter
  static DateTime getEndOfQuarter(DateTime date) {
    final quarter = ((date.month - 1) ~/ 3) + 1;
    final endMonth = quarter * 3;
    return DateTime(date.year, endMonth + 1, 0, 23, 59, 59);
  }

  /// Get start of year
  static DateTime getStartOfYear(DateTime date) {
    return DateTime(date.year, 1, 1);
  }

  /// Get end of year
  static DateTime getEndOfYear(DateTime date) {
    return DateTime(date.year, 12, 31, 23, 59, 59);
  }

  /// Add business days
  static DateTime addBusinessDays(DateTime date, int days) {
    DateTime result = date;
    int remainingDays = days.abs();
    
    while (remainingDays > 0) {
      result = days > 0 ? result.add(const Duration(days: 1)) : result.subtract(const Duration(days: 1));
      
      if (isWeekday(result)) {
        remainingDays--;
      }
    }
    
    return result;
  }

  /// Get zodiac sign
  static String getZodiacSign(DateTime date) {
    final month = date.month;
    final day = date.day;
    
    if ((month == 3 && day >= 21) || (month == 4 && day <= 19)) return 'Aries';
    if ((month == 4 && day >= 20) || (month == 5 && day <= 20)) return 'Taurus';
    if ((month == 5 && day >= 21) || (month == 6 && day <= 20)) return 'Gemini';
    if ((month == 6 && day >= 21) || (month == 7 && day <= 22)) return 'Cancer';
    if ((month == 7 && day >= 23) || (month == 8 && day <= 22)) return 'Leo';
    if ((month == 8 && day >= 23) || (month == 9 && day <= 22)) return 'Virgo';
    if ((month == 9 && day >= 23) || (month == 10 && day <= 22)) return 'Libra';
    if ((month == 10 && day >= 23) || (month == 11 && day <= 21)) return 'Scorpio';
    if ((month == 11 && day >= 22) || (month == 12 && day <= 21)) return 'Sagittarius';
    if ((month == 12 && day >= 22) || (month == 1 && day <= 19)) return 'Capricorn';
    if ((month == 1 && day >= 20) || (month == 2 && day <= 18)) return 'Aquarius';
    return 'Pisces';
  }

  /// Get Chinese zodiac sign
  static String getChineseZodiacSign(DateTime date) {
    final animals = ['Rat', 'Ox', 'Tiger', 'Rabbit', 'Dragon', 'Snake', 'Horse', 'Goat', 'Monkey', 'Rooster', 'Dog', 'Pig'];
    final year = date.year;
    return animals[(year - 4) % 12];
  }

  /// Calculate distance between two coordinates (Haversine formula)
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2, {
    DistanceUnit unit = DistanceUnit.kilometers,
  }) {
    const double earthRadius = 6371; // Earth's radius in kilometers
    
    final double dLat = _toRadians(lat2 - lat1);
    final double dLon = _toRadians(lon2 - lon1);
    
    final double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRadians(lat1)) * math.cos(_toRadians(lat2)) *
        math.sin(dLon / 2) * math.sin(dLon / 2);
    
    final double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    double distance = earthRadius * c;
    
    // Convert to requested unit
    switch (unit) {
      case DistanceUnit.miles:
        distance *= 0.621371;
        break;
      case DistanceUnit.nautical:
        distance *= 0.539957;
        break;
      case DistanceUnit.meters:
        distance *= 1000;
        break;
      case DistanceUnit.feet:
        distance *= 5280;
        break;
      case DistanceUnit.kilometers:
      default:
        break;
    }
    
    return distance;
  }

  /// Convert degrees to radians
  static double _toRadians(double degrees) {
    return degrees * (math.pi / 180);
  }

  /// Convert radians to degrees
  static double toDegrees(double radians) {
    return radians * (180 / math.pi);
  }

  /// Calculate bearing between two coordinates
  static double calculateBearing(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final double dLon = _toRadians(lon2 - lon1);
    
    final double y = math.sin(dLon) * math.cos(_toRadians(lat2));
    final double x = math.cos(_toRadians(lat1)) * math.sin(_toRadians(lat2)) -
        math.sin(_toRadians(lat1)) * math.cos(_toRadians(lat2)) * math.cos(dLon);
    
    double bearing = math.atan2(y, x);
    bearing = toDegrees(bearing);
    bearing = (bearing + 360) % 360;
    
    return bearing;
  }

  /// Calculate midpoint between two coordinates
  static (double lat, double lon) calculateMidpoint(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final double dLon = _toRadians(lon2 - lon1);
    
    final double lat1Rad = _toRadians(lat1);
    final double lat2Rad = _toRadians(lat2);
    final double lon1Rad = _toRadians(lon1);
    
    final double bx = math.cos(lat2Rad) * math.cos(dLon);
    final double by = math.cos(lat2Rad) * math.sin(dLon);
    
    final double lat3 = math.atan2(
      math.sin(lat1Rad) + math.sin(lat2Rad),
      math.sqrt((math.cos(lat1Rad) + bx) * (math.cos(lat1Rad) + bx) + by * by),
    );
    
    final double lon3 = lon1Rad + math.atan2(by, math.cos(lat1Rad) + bx);
    
    return (toDegrees(lat3), toDegrees(lon3));
  }

  /// Check if point is within radius of center
  static bool isWithinRadius(
    double centerLat,
    double centerLon,
    double pointLat,
    double pointLon,
    double radius, {
    DistanceUnit unit = DistanceUnit.kilometers,
  }) {
    final distance = calculateDistance(
      centerLat,
      centerLon,
      pointLat,
      pointLon,
      unit: unit,
    );
    return distance <= radius;
  }

  /// Generate random coordinate within radius
  static (double lat, double lon) generateRandomCoordinate(
    double centerLat,
    double centerLon,
    double radius, {
    DistanceUnit unit = DistanceUnit.kilometers,
  }) {
    final random = math.Random();
    
    // Convert radius to degrees
    double radiusInDegrees = radius / 111.32; // Approximate conversion
    
    // Generate random angle and distance
    final double angle = random.nextDouble() * 2 * math.pi;
    final double distance = random.nextDouble() * radiusInDegrees;
    
    // Calculate new coordinates
    final double newLat = centerLat + distance * math.cos(angle);
    final double newLon = centerLon + distance * math.sin(angle);
    
    return (newLat, newLon);
  }

  /// Calculate area of polygon (Shoelace formula)
  static double calculatePolygonArea(List<List<double>> coordinates) {
    if (coordinates.length < 3) return 0.0;
    
    double area = 0.0;
    
    for (int i = 0; i < coordinates.length; i++) {
      final j = (i + 1) % coordinates.length;
      area += coordinates[i][0] * coordinates[j][1];
      area -= coordinates[j][0] * coordinates[i][1];
    }
    
    return area.abs() / 2.0;
  }

  /// Calculate perimeter of polygon
  static double calculatePolygonPerimeter(List<List<double>> coordinates) {
    if (coordinates.length < 2) return 0.0;
    
    double perimeter = 0.0;
    
    for (int i = 0; i < coordinates.length; i++) {
      final j = (i + 1) % coordinates.length;
      final dx = coordinates[j][0] - coordinates[i][0];
      final dy = coordinates[j][1] - coordinates[i][1];
      perimeter += math.sqrt(dx * dx + dy * dy);
    }
    
    return perimeter;
  }

  /// Check if point is inside polygon
  static bool isPointInPolygon(
    double pointX,
    double pointY,
    List<List<double>> polygon,
  ) {
    if (polygon.length < 3) return false;
    
    bool inside = false;
    int j = polygon.length - 1;
    
    for (int i = 0; i < polygon.length; i++) {
      final xi = polygon[i][0];
      final yi = polygon[i][1];
      final xj = polygon[j][0];
      final yj = polygon[j][1];
      
      if (((yi > pointY) != (yj > pointY)) &&
          (pointX < (xj - xi) * (pointY - yi) / (yj - yi) + xi)) {
        inside = !inside;
      }
      
      j = i;
    }
    
    return inside;
  }

  /// Calculate standard deviation
  static double calculateStandardDeviation(List<double> values) {
    if (values.isEmpty) return 0.0;
    
    final mean = values.reduce((a, b) => a + b) / values.length;
    final variance = values
        .map((value) => math.pow(value - mean, 2))
        .reduce((a, b) => a + b) / values.length;
    
    return math.sqrt(variance);
  }

  /// Calculate median
  static double calculateMedian(List<double> values) {
    if (values.isEmpty) return 0.0;
    
    final sorted = List<double>.from(values)..sort();
    final length = sorted.length;
    
    if (length.isOdd) {
      return sorted[length ~/ 2];
    } else {
      return (sorted[length ~/ 2 - 1] + sorted[length ~/ 2]) / 2;
    }
  }

  /// Calculate mode
  static List<double> calculateMode(List<double> values) {
    if (values.isEmpty) return [];
    
    final frequency = <double, int>{};
    for (final value in values) {
      frequency[value] = (frequency[value] ?? 0) + 1;
    }
    
    final maxFrequency = frequency.values.reduce(math.max);
    return frequency.entries
        .where((entry) => entry.value == maxFrequency)
        .map((entry) => entry.key)
        .toList();
  }

  /// Calculate percentile
  static double calculatePercentile(List<double> values, double percentile) {
    if (values.isEmpty) return 0.0;
    
    final sorted = List<double>.from(values)..sort();
    final index = (percentile / 100) * (sorted.length - 1);
    
    if (index.isInteger) {
      return sorted[index.toInt()];
    } else {
      final lower = index.floor();
      final upper = index.ceil();
      final weight = index - lower;
      return sorted[lower] * (1 - weight) + sorted[upper] * weight;
    }
  }

  /// Calculate correlation coefficient
  static double calculateCorrelation(List<double> x, List<double> y) {
    if (x.length != y.length || x.isEmpty) return 0.0;
    
    final n = x.length;
    final sumX = x.reduce((a, b) => a + b);
    final sumY = y.reduce((a, b) => a + b);
    final sumXY = x.asMap().entries.map((entry) => entry.value * y[entry.key]).reduce((a, b) => a + b);
    final sumX2 = x.map((value) => value * value).reduce((a, b) => a + b);
    final sumY2 = y.map((value) => value * value).reduce((a, b) => a + b);
    
    final numerator = n * sumXY - sumX * sumY;
    final denominator = math.sqrt((n * sumX2 - sumX * sumX) * (n * sumY2 - sumY * sumY));
    
    return denominator == 0 ? 0.0 : numerator / denominator;
  }

  /// Calculate linear regression
  static LinearRegressionResult calculateLinearRegression(List<double> x, List<double> y) {
    if (x.length != y.length || x.isEmpty) {
      return LinearRegressionResult(0, 0, 0);
    }
    
    final n = x.length;
    final sumX = x.reduce((a, b) => a + b);
    final sumY = y.reduce((a, b) => a + b);
    final sumXY = x.asMap().entries.map((entry) => entry.value * y[entry.key]).reduce((a, b) => a + b);
    final sumX2 = x.map((value) => value * value).reduce((a, b) => a + b);
    
    final slope = (n * sumXY - sumX * sumY) / (n * sumX2 - sumX * sumX);
    final intercept = (sumY - slope * sumX) / n;
    final correlation = calculateCorrelation(x, y);
    
    return LinearRegressionResult(slope, intercept, correlation);
  }

  /// Round to nearest multiple
  static double roundToMultiple(double value, double multiple) {
    return (value / multiple).round() * multiple;
  }

  /// Clamp value between min and max
  static double clamp(double value, double min, double max) {
    return value.clamp(min, max);
  }

  /// Interpolate between two values
  static double interpolate(double start, double end, double t) {
    return start + (end - start) * t.clamp(0.0, 1.0);
  }

  /// Ease in-out interpolation
  static double easeInOut(double t) {
    return t < 0.5
        ? 2 * t * t
        : -1 + (4 - 2 * t) * t;
  }

  /// Ease in interpolation
  static double easeIn(double t) {
    return t * t;
  }

  /// Ease out interpolation
  static double easeOut(double t) {
    return 1 - (1 - t) * (1 - t);
  }

  /// Bounce interpolation
  static double bounce(double t) {
    if (t < 1 / 2.75) {
      return 7.5625 * t * t;
    } else if (t < 2 / 2.75) {
      return 7.5625 * (t -= 1.5 / 2.75) * t + 0.75;
    } else if (t < 2.5 / 2.75) {
      return 7.5625 * (t -= 2.25 / 2.75) * t + 0.9375;
    } else {
      return 7.5625 * (t -= 2.625 / 2.75) * t + 0.984375;
    }
  }

  /// Elastic interpolation
  static double elastic(double t) {
    return -math.pow(2, 10 * (t - 1)) * math.sin((t - 1.1) * 5 * math.pi);
  }

  /// Back interpolation
  static double back(double t) {
    return t * t * (2.70158 * t - 1.70158);
  }

  /// Create debounced function
  static Function createDebouncedFunction(
    Function function,
    Duration delay, {
    Function? onDebounce,
  }) {
    Timer? timer;
    
    return () {
      if (timer != null) {
        timer!.cancel();
        onDebounce?.call();
      }
      
      timer = Timer(delay, () {
        function();
        timer = null;
      });
    };
  }

  /// Create throttled function
  static Function createThrottledFunction(
    Function function,
    Duration interval,
  ) {
    bool isThrottled = false;
    
    return () {
      if (isThrottled) return;
      
      isThrottled = true;
      function();
      
      Timer(interval, () {
        isThrottled = false;
      });
    };
  }

  /// Create memoized function
  static T Function<T>() createMemoizedFunction<T>(
    T Function() function,
  ) {
    T? cachedResult;
    
    return () {
      if (cachedResult == null) {
        cachedResult = function();
      }
      return cachedResult!;
    };
  }

  /// Retry function with exponential backoff
  static Future<T> retryWithBackoff<T>(
    Future<T> Function() function, {
    int maxRetries = 3,
    Duration initialDelay = const Duration(seconds: 1),
    double backoffMultiplier = 2.0,
  }) async {
    Exception? lastException;
    Duration delay = initialDelay;
    
    for (int attempt = 0; attempt <= maxRetries; attempt++) {
      try {
        return await function();
      } catch (e) {
        lastException = e as Exception;
        
        if (attempt == maxRetries) {
          break;
        }
        
        await Future.delayed(delay);
        delay = Duration(
          milliseconds: (delay.inMilliseconds * backoffMultiplier).round(),
        );
      }
    }
    
    throw lastException!;
  }

  /// Wait for condition
  static Future<bool> waitForCondition(
    bool Function() condition, {
    Duration timeout = const Duration(seconds: 30),
    Duration interval = const Duration(milliseconds: 100),
  }) async {
    final stopwatch = Stopwatch()..start();
    
    while (!stopwatch.elapsed.isAfter(timeout)) {
      if (condition()) {
        return true;
      }
      await Future.delayed(interval);
    }
    
    return false;
  }

  /// Create timeout for future
  static Future<T> timeout<T>(
    Future<T> future, {
    Duration timeout = const Duration(seconds: 30),
    T? defaultValue,
  }) async {
    try {
      return await future.timeout(timeout);
    } catch (e) {
      if (defaultValue != null) {
        return defaultValue;
      }
      rethrow;
    }
  }

  /// Batch process items
  static Future<List<R>> batchProcess<T, R>(
    List<T> items,
    Future<R> Function(T) processor, {
    int batchSize = 10,
    Duration delay = Duration.zero,
  }) async {
    final results = <R>[];
    
    for (int i = 0; i < items.length; i += batchSize) {
      final batch = items.skip(i).take(batchSize).toList();
      final batchResults = await Future.wait(
        batch.map(processor),
        eagerError: false,
      );
      results.addAll(batchResults);
      
      if (delay.inMilliseconds > 0) {
        await Future.delayed(delay);
      }
    }
    
    return results;
  }

  /// Create rate limiter
  static RateLimiter createRateLimiter({
    int maxRequests = 10,
    Duration window = const Duration(seconds: 1),
  }) {
    return RateLimiter(maxRequests: maxRequests, window: window);
  }

  /// Create circuit breaker
  static CircuitBreaker createCircuitBreaker({
    int failureThreshold = 5,
    Duration recoveryTimeout = const Duration(seconds: 60),
    Duration timeout = const Duration(seconds: 30),
  }) {
    return CircuitBreaker(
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
    return Cache<K, V>(maxSize: maxSize, ttl: ttl);
  }

  /// Create queue
  static Queue<T> createQueue<T>() {
    return Queue<T>();
  }

  /// Create stack
  static Stack<T> createStack<T>() {
    return Stack<T>();
  }

  /// Create priority queue
  static PriorityQueue<T> createPriorityQueue<T>({
    required int Function(T, T) compare,
  }) {
    return PriorityQueue<T>(compare: compare);
  }
}

/// Distance unit enum
enum DistanceUnit {
  kilometers,
  miles,
  nautical,
  meters,
  feet,
}

/// Linear regression result
class LinearRegressionResult {
  final double slope;
  final double intercept;
  final double correlation;

  LinearRegressionResult(this.slope, this.intercept, this.correlation);

  /// Predict y value for given x
  double predict(double x) {
    return slope * x + intercept;
  }

  @override
  String toString() {
    return 'LinearRegressionResult(slope: $slope, intercept: $intercept, correlation: $correlation)';
  }
}

/// Rate limiter
class RateLimiter {
  final int maxRequests;
  final Duration window;
  final List<DateTime> _requests = [];

  RateLimiter({
    required this.maxRequests,
    required this.window,
  });

  /// Check if request is allowed
  bool isAllowed() {
    final now = DateTime.now();
    
    // Remove old requests
    _requests.removeWhere((request) => now.difference(request) > window);
    
    // Check if under limit
    return _requests.length < maxRequests;
  }

  /// Record request
  void record() {
    _requests.add(DateTime.now());
  }

  /// Get remaining requests
  int get remainingRequests => math.max(0, maxRequests - _requests.length);

  /// Get reset time
  DateTime get resetTime {
    if (_requests.isEmpty) {
      return DateTime.now().add(window);
    }
    return _requests.first.add(window);
  }

  /// Wait for available slot
  Future<void> waitForSlot() async {
    while (!isAllowed()) {
      final reset = resetTime;
      final now = DateTime.now();
      final waitTime = reset.isAfter(now) ? reset.difference(now) : Duration.zero;
      await Future.delayed(waitTime);
    }
  }
}

/// Circuit breaker
class CircuitBreaker {
  final int failureThreshold;
  final Duration recoveryTimeout;
  final Duration timeout;
  
  int _failureCount = 0;
  CircuitBreakerState _state = CircuitBreakerState.closed;
  DateTime? _lastFailureTime;

  CircuitBreaker({
    required this.failureThreshold,
    required this.recoveryTimeout,
    required this.timeout,
  });

  /// Execute function with circuit breaker
  Future<T> execute<T>(Future<T> Function() function) async {
    if (_state == CircuitBreakerState.open) {
      if (_shouldAttemptReset()) {
        _state = CircuitBreakerState.halfOpen;
      } else {
        throw CircuitBreakerOpenException();
      }
    }

    try {
      final result = await Helpers.timeout(function, timeout: timeout);
      _onSuccess();
      return result;
    } catch (e) {
      _onFailure();
      rethrow;
    }
  }

  /// Check if should attempt reset
  bool _shouldAttemptReset() {
    if (_lastFailureTime == null) return false;
    return DateTime.now().difference(_lastFailureTime!) > recoveryTimeout;
  }

  /// Handle success
  void _onSuccess() {
    _failureCount = 0;
    _state = CircuitBreakerState.closed;
  }

  /// Handle failure
  void _onFailure() {
    _failureCount++;
    _lastFailureTime = DateTime.now();
    
    if (_failureCount >= failureThreshold) {
      _state = CircuitBreakerState.open;
    }
  }

  /// Get current state
  CircuitBreakerState get state => _state;

  /// Get failure count
  int get failureCount => _failureCount;
}

/// Circuit breaker state
enum CircuitBreakerState {
  closed,
  open,
  halfOpen,
}

/// Circuit breaker open exception
class CircuitBreakerOpenException implements Exception {
  final String message = 'Circuit breaker is open';
  
  @override
  String toString() => message;
}

/// Simple cache implementation
class Cache<K, V> {
  final int maxSize;
  final Duration ttl;
  final Map<K, CacheEntry<V>> _cache = {};

  Cache({
    required this.maxSize,
    required this.ttl,
  });

  /// Get value from cache
  V? get(K key) {
    final entry = _cache[key];
    if (entry == null) return null;
    
    if (DateTime.now().difference(entry.timestamp) > ttl) {
      _cache.remove(key);
      return null;
    }
    
    return entry.value;
  }

  /// Set value in cache
  void set(K key, V value) {
    if (_cache.length >= maxSize) {
      _cache.remove(_cache.keys.first);
    }
    
    _cache[key] = CacheEntry(value, DateTime.now());
  }

  /// Remove key from cache
  void remove(K key) {
    _cache.remove(key);
  }

  /// Clear cache
  void clear() {
    _cache.clear();
  }

  /// Get cache size
  int get size => _cache.length;

  /// Check if key exists
  bool containsKey(K key) {
    return get(key) != null;
  }
}

/// Cache entry
class CacheEntry<V> {
  final V value;
  final DateTime timestamp;

  CacheEntry(this.value, this.timestamp);
}

/// Simple queue implementation
class Queue<T> {
  final List<T> _items = [];

  /// Add item to queue
  void enqueue(T item) {
    _items.add(item);
  }

  /// Remove item from queue
  T? dequeue() {
    if (_items.isEmpty) return null;
    return _items.removeAt(0);
  }

  /// Peek at front item
  T? peek() {
    if (_items.isEmpty) return null;
    return _items.first;
  }

  /// Check if queue is empty
  bool get isEmpty => _items.isEmpty;

  /// Check if queue is not empty
  bool get isNotEmpty => _items.isNotEmpty;

  /// Get queue size
  int get size => _items.length;

  /// Clear queue
  void clear() {
    _items.clear();
  }

  /// Convert to list
  List<T> toList() {
    return List.from(_items);
  }
}

/// Simple stack implementation
class Stack<T> {
  final List<T> _items = [];

  /// Push item to stack
  void push(T item) {
    _items.add(item);
  }

  /// Pop item from stack
  T? pop() {
    if (_items.isEmpty) return null;
    return _items.removeLast();
  }

  /// Peek at top item
  T? peek() {
    if (_items.isEmpty) return null;
    return _items.last;
  }

  /// Check if stack is empty
  bool get isEmpty => _items.isEmpty;

  /// Check if stack is not empty
  bool get isNotEmpty => _items.isNotEmpty;

  /// Get stack size
  int get size => _items.length;

  /// Clear stack
  void clear() {
    _items.clear();
  }

  /// Convert to list
  List<T> toList() {
    return List.from(_items.reversed);
  }
}

/// Simple priority queue implementation
class PriorityQueue<T> {
  final List<T> _items = [];
  final int Function(T, T) compare;

  PriorityQueue({required this.compare});

  /// Add item to priority queue
  void enqueue(T item) {
    _items.add(item);
    _items.sort(compare);
  }

  /// Remove item from priority queue
  T? dequeue() {
    if (_items.isEmpty) return null;
    return _items.removeAt(0);
  }

  /// Peek at highest priority item
  T? peek() {
    if (_items.isEmpty) return null;
    return _items.first;
  }

  /// Check if priority queue is empty
  bool get isEmpty => _items.isEmpty;

  /// Check if priority queue is not empty
  bool get isNotEmpty => _items.isNotEmpty;

  /// Get priority queue size
  int get size => _items.length;

  /// Clear priority queue
  void clear() {
    _items.clear();
  }

  /// Convert to list
  List<T> toList() {
    return List.from(_items);
  }
}
