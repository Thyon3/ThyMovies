import 'package:flutter/material.dart';

/// Extension methods for common Flutter widgets and data types
/// 
/// This file provides convenient extension methods to reduce boilerplate code
/// and improve developer productivity

/// Extension on String
extension StringExtensions on String {
  /// Check if string is null or empty
  bool get isNullOrEmpty => isEmpty;

  /// Check if string is not null or empty
  bool get isNotNullOrNotEmpty => isNotEmpty;

  /// Capitalize first letter
  String capitalizeFirst() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Capitalize all words
  String capitalizeWords() {
    return split(' ')
        .map((word) => word.capitalizeFirst())
        .join(' ');
  }

  /// Truncate string to specified length
  String truncate(int length, {String suffix = '...'}) {
    if (length <= this.length) return this;
    return '${substring(0, length)}$suffix';
  }

  /// Remove all whitespace
  String removeAllWhitespace() {
    return replaceAll(RegExp(r'\s+'), '');
  }

  /// Check if string is valid email
  bool get isValidEmail {
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(this);
  }

  /// Check if string is valid phone number
  bool get isValidPhone {
    return RegExp(r'^\+?[0-9]{10,15}$').hasMatch(this);
  }

  /// Check if string is numeric
  bool get isNumeric {
    return double.tryParse(this) != null;
  }

  /// Check if string is alphabetic
  bool get isAlphabetic {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(this);
  }

  /// Check if string is alphanumeric
  bool get isAlphanumeric {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }

  /// Convert to title case
  String toTitleCase() {
    return split(' ')
        .map((word) => word.capitalizeFirst())
        .join(' ');
  }

  /// Convert to camel case
  String toCamelCase() {
    final words = split('_');
    if (words.length == 1) return words.first.toLowerCase();
    return words.map((word) => word.toLowerCase()).skip(1).map((word) {
      return word.capitalizeFirst();
    }).join('');
  }

  /// Convert to snake case
  String toSnakeCase() {
    return replaceAllMapped(RegExp(r'[A-Z]'), (match) {
      final index = match.start;
      if (index == 0) return match.toLowerCase();
      return '_${match.toLowerCase()}';
    });
  }

  /// Extract numbers from string
  String extractNumbers() {
    return replaceAll(RegExp(r'[^0-9]'), '');
  }

  /// Check if string contains URL
  bool get isUrl {
    try {
      final uri = Uri.parse(this);
      return uri.hasScheme && (uri.hasAuthority || uri.path.isNotEmpty);
    } catch (e) {
      return false;
    }
  }

  /// Format as currency
  String formatAsCurrency(String symbol) {
    if (isEmpty) return '';
    try {
      final number = double.parse(removeAllWhitespace());
      return '$symbol${number.toStringAsFixed(2)}';
    } catch (e) {
      return this;
    }
  }

  /// Mask sensitive information
  String maskSensitive({int visible = 4, String mask = '*'}) {
    if (length <= visible) return this;
    return '${substring(0, visible)}${mask * (length - visible)}';
  }

  /// Generate a hash for the string
  String get hash {
    return hashCode.toString();
  }

  /// Check if string contains any of the given substrings
  bool containsAny(List<String> substrings) {
    return substrings.any((substring) => contains(substring));
  }

  /// Check if string starts with any of the given prefixes
  bool startsWithAny(List<String> prefixes) {
    return prefixes.any((prefix) => startsWith(prefix));
  }

  /// Check if string ends with any of the given suffixes
  bool endsWithAny(List<String> suffixes) {
    return suffixes.any((suffix) => endsWith(suffix));
  }

  /// Get first characters
  String firstChars(int count) {
    return substring(0, count.clamp(0, length));
  }

  /// Get last characters
  String lastChars(int count) {
    return substring(length - count.clamp(0, length));
  }

  /// Remove HTML tags
  String removeHtmlTags() {
    return replaceAll(RegExp(r'<[^>]*>'), '');
  }

  /// Convert to safe filename
  String toSafeFilename() {
    return removeAllWhitespace()
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\-_.]'), '_')
        .replaceAll(RegExp(r'_+'), '_');
  }

  /// Get file extension
  String getFileExtension() {
    final lastDot = lastIndexOf('.');
    return lastDot != -1 ? substring(lastDot + 1) : '';
  }

  /// Check if string has valid file extension
  bool hasValidFileExtension(List<String> validExtensions) {
    final extension = getFileExtension().toLowerCase();
    return validExtensions.contains(extension);
  }

  /// Generate random string based on this
  String generateRandomString({int length = 10}) {
    final random = DateTime.now().millisecondsSinceEpoch;
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    return String.fromCharCodes(
      Iterable.generate(length, (index) => chars.codeUnitAt((random + index) % chars.length)),
    );
  }

  /// Levenshtein distance to another string
  int levenshteinDistance(String other) {
    if (this == other) return 0;
    if (this.isEmpty) return other.length;
    if (other.isEmpty) return this.length;

    final matrix = List.generate(
      this.length + 1,
      (i) => List.generate(other.length + 1, (j) => 0),
    );

    for (int i = 0; i < this.length; i++) {
      for (int j = 0; j < other.length; j++) {
        final cost = this[i] == other[j] ? 0 : 1;
        matrix[i + 1][j + 1] = cost;
      }
    }

    for (int i = 1; i <= this.length; i++) {
      for (int j = 0; j < other.length; j++) {
        matrix[i][j] = math.min(
          matrix[i - 1][j] + 1,
          matrix[i][j - 1] + 1,
          matrix[i - 1][j - 1] + cost,
        );
      }
    }

    return matrix[this.length][other.length];
  }

  /// Calculate similarity ratio (0-1)
  double similarityTo(String other) {
    final distance = levenshteinDistance(other);
    final maxLength = math.max(this.length, other.length);
    return maxLength == 0 ? 1.0 : (maxLength - distance) / maxLength;
  }
}

/// Extension on DateTime
extension DateTimeExtensions on DateTime {
  /// Format as readable string
  String toReadableString() {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inDays > 365) {
      return '${(difference.inDays ~/ 365)} years ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays ~/ 30)} months ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minutes ago';
    } else {
      return 'Just now';
    }
  }

  /// Format as short date string
  String toShortDateString() {
    return '${day.toString().padLeft(2, '0')}/${month.toString().padLeft(2, '0')}/${year}';
  }

  /// Format as time string
  String toTimeString() {
    final hour = hour.toString().padLeft(2, '0');
    final minute = minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  /// Format as date time string
  String toDateTimeString() {
    return '${toShortDateString()} ${toTimeString()}';
  }

  /// Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return day == now.day && month == now.month && year == now.year;
  }

  /// Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return day == yesterday.day && month == yesterday.month && year == yesterday.year;
  }

  /// Check if date is this week
  bool get isThisWeek {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    return isAfter(startOfWeek) && isBefore(endOfWeek);
  }

  /// Check if date is this month
  bool get isThisMonth {
    final now = DateTime.now();
    return month == now.month && year == now.year;
  }

  /// Check if date is this year
  bool get isThisYear {
    final now = DateTime.now();
    return year == now.year;
  }

  /// Get start of day
  DateTime get startOfDay {
    return DateTime(year, month, day);
  }

  /// Get end of day
  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59, 999);
  }

  /// Get start of week
  DateTime get startOfWeek {
    return subtract(Duration(days: weekday - 1));
  }

  /// Get end of week
  DateTime get endOfWeek {
    return startOfWeek.add(const Duration(days: 6));
  }

  /// Get start of month
  DateTime get startOfMonth {
    return DateTime(year, month, 1);
  }

  /// Get end of month
  DateTime get endOfMonth {
    return DateTime(year, month + 1, 0, 0, 0, -1);
  }

  /// Add days
  DateTime addDays(int days) {
    return add(Duration(days: days));
  }

  /// Subtract days
  DateTime subtractDays(int days) {
    return subtract(Duration(days: days));
  }

  /// Add months
  DateTime addMonths(int months) {
    return add(Duration(days: months * 30));
  }

  /// Subtract months
  DateTime subtractMonths(int months) {
    return subtract(Duration(days: months * 30));
  }

  /// Get age in years
  int get ageInYears {
    final now = DateTime.now();
    int age = now.year - year;
    if (now.month < month || (now.month == month && now.day < day)) {
      age--;
    }
    return age;
  }

  /// Get age in months
  int get ageInMonths {
    final now = DateTime.now();
    int months = (now.year - year) * 12 + (now.month - month);
    if (now.day < day || (now.month == month && now.day < day)) {
      months--;
    }
    return months;
  }

  /// Check if date is before another date
  bool isBeforeDate(DateTime other) {
    return isBefore(other);
  }

  /// Check if date is after another date
  bool isAfterDate(DateTime other) {
    return isAfter(other);
  }

  /// Check if date is same as another date
  bool isSameDate(DateTime other) {
    return day == other.day && month == other.month && year == other.year;
  }

  /// Get days between two dates
  int daysBetween(DateTime other) {
    final difference = other.difference(this);
    return difference.inDays.abs();
  }

  /// Get weeks between two dates
  int weeksBetween(DateTime other) {
    final difference = other.difference(this);
    return (difference.inDays / 7).floor();
  }

  /// Get months between two dates
  int monthsBetween(DateTime other) {
    final difference = other.difference(this);
    return (difference.inDays / 30).floor();
  }
}

/// Extension on num
extension NumExtensions on num {
  /// Round to specified decimal places
  double roundToDecimalPlaces(int places) {
    final factor = math.pow(10, places);
    return (this * factor).round() / factor;
  }

  /// Format as currency
  String formatAsCurrency({
    String symbol = '\$',
    int decimalDigits = 2,
    String locale = 'en_US',
  }) {
    return toStringAsFixed(decimalDigits);
  }

  /// Format as percentage
  String formatAsPercentage({
    int decimalDigits = 1,
    String locale = 'en_US',
  }) {
    return '${(this * 100).roundToDecimalPlaces(decimalDigits)}%';
  }

  /// Check if number is between range
  bool isBetween(num min, num max) {
    return this >= min && this <= max;
  }

  /// Check if number is positive
  bool get isPositive => this > 0;

  /// Check if number is negative
  bool get isNegative => this < 0;

  /// Check if number is zero
  bool get isZero => this == 0;

  /// Get absolute value
  num get absolute => abs();

  /// Get sign
  int get sign => this >= 0 ? 1 : -1;

  /// Clamp to range
  num clampToRange(num min, num max) {
    return this.clamp(min, max);
  }

  /// Convert to readable size
  String toReadableSize() {
    if (this < 1024) return '${this.toInt()} B';
    if (this < 1024 * 1024) return '${(this / 1024).toStringAsFixed(1)} KB';
    if (this < 1024 * 1024 * 1024) return '${(this / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(this / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  /// Convert to readable duration
  String toReadableDuration() {
    if (this < 60) return '${this.toInt()}s';
    if (this < 3600) return '${(this / 60).toInt()}m ${this % 60}s';
    return '${(this / 3600).toInt()}h ${(this % 3600 ~/ 60)}m ${this % 3600 % 60}s';
  }

  /// Check if number is even
  bool get isEven => this % 2 == 0;

  /// Check if number is odd
  bool get isOdd => this % 2 != 0;

  /// Get next even number
  num get nextEven => isEven ? this + 2 : this + 1;

  /// Get next odd number
  num get nextOdd => isOdd ? this + 2 : this + 1;

  /// Round to nearest multiple
  num roundToMultiple(num multiple) {
    return (this / multiple).round() * multiple;
  }

  /// Round up to nearest multiple
  num roundUpToMultiple(num multiple) {
    return (this / multiple).ceil() * multiple;
  }

  /// Round down to nearest multiple
  num roundDownToMultiple(num multiple) {
    return (this / multiple).floor() * multiple;
  }
}

/// Extension on List
extension ListExtensions<T> on List<T> {
  /// Check if list is null or empty
  bool get isNullOrEmpty => isEmpty;

  /// Check if list is not null or empty
  bool get isNotNullOrNotEmpty => isNotEmpty;

  /// Get first element or null
  T? get firstOrNull => isEmpty ? null : first;

  /// Get last element or null
  T? get lastOrNull => isEmpty ? null : last;

  /// Get element at index or null
  T? getAtIndexOrNull(int index) {
    if (index < 0 || index >= length) return null;
    return this[index];
  }

  /// Get first element that satisfies condition
  T? firstWhereOrNull(bool Function(T element) test) {
    try {
      return firstWhere(test);
    } catch (e) {
      return null;
    }
  }

  /// Get last element that satisfies condition
  T? lastWhereOrNull(bool Function(T element) test) {
    try {
      return lastWhere(test);
    } catch (e) {
      return null;
    }
  }

  /// Check if list contains element that satisfies condition
  bool anyWhere(bool Function(T element) test) {
    return any(test);
  }

  /// Check if all elements satisfy condition
  bool everyWhere(bool Function(T element) test) {
    return every(test);
  }

  /// Get random element
  T? getRandom() {
    if (isEmpty) return null;
    return this[DateTime.now().millisecondSinceEpoch % length];
  }

  /// Shuffle list
  List<T> shuffled() {
    final list = List<T>.from(this);
    list.shuffle();
    return list;
  }

  /// Take first n elements
  List<T> takeFirst(int n) {
    return take(math.min(n, length));
  }

  /// Take last n elements
  List<T> takeLast(int n) {
    return skip(math.max(0, length - n)).toList();
  }

  /// Skip first n elements
  List<T> skipFirst(int n) {
    return skip(n);
  }

  /// Skip last n elements
  List<T> skipLast(int n) {
    return take(math.max(0, length - n));
  }

  /// Get unique elements
  List<T> unique() {
    return toSet().toList();
  }

  /// Group elements by key
  Map<K, List<T>> groupBy<K>(K Function(T element) key) {
    final map = <K, List<T>>{};
    for (final element in this) {
      final groupKey = key(element);
      map.putIfAbsent(groupKey, () => []).add(element);
    }
    return map;
  }

  /// Sort list
  List<T> sortBy(Comparable Function(T element) compare) {
    final list = List<T>.from(this);
    list.sort(compare);
    return list;
  }

  /// Sort list by property
  List<T> sortByProperty<K>(K Function(T element) key, {bool descending = false}) {
    final list = List<T>.from(this);
    list.sort((a, b) {
      final aValue = key(a);
      final bValue = key(b);
      return descending ? bValue.compareTo(aValue) : aValue.compareTo(bValue);
    });
    return list;
  }

  /// Find element or return default
  T? firstWhereOrDefault(bool Function(T element) test, T? defaultValue) {
    try {
      return firstWhere(test);
    } catch (e) {
      return defaultValue;
    }
  }

  /// Find element or return default
  T? lastWhereOrDefault(bool Function(T element) test, T? defaultValue) {
    try {
      return lastWhere(test);
    } catch (e) {
      return defaultValue;
    }
  }

  /// Check if list contains any element from another list
  bool containsAny(List<T> other) {
    return any((element) => other.contains(element));
  }

  /// Check if list contains all elements from another list
  bool containsAll(List<T> other) {
    return other.every((element) => contains(element));
  }

  /// Get sum of numeric values
  num sum() {
    if (isEmpty) return 0;
    return reduce((a, b) => a + b);
  }

  /// Get average of numeric values
  double average() {
    if (isEmpty) return 0.0;
    return sum() / length;
  }

  /// Get minimum value
  T getMin() {
    if (isEmpty) throw StateError('Cannot get min of empty list');
    return reduce((a, b) => a.compareTo(b) < 0 ? a : b);
  }

  /// Get maximum value
  T getMax() {
    if (isEmpty) throw StateError('Cannot get max of empty list');
    return reduce((a, b) => a.compareTo(b) > 0 ? a : b);
  }

  /// Get sum of numeric values by property
  num sumBy<R>(R Function(T element) property) {
    if (isEmpty) return 0;
    return map(property).sum();
  }

  /// Get average of numeric values by property
  double averageBy<R>(R Function(T element) property) {
    if (isEmpty) return 0.0;
    return map(property).average();
  }

  /// Join elements into string
  String join([String separator = ', ']) {
    return join(separator);
  }

  /// Join elements into string with separator
  String joinWithSeparator(String separator) {
    return join(separator);
  }

  /// Check if list contains element
  bool containsElement(T element) {
    return contains(element);
  }

  /// Get index of element
  int indexOfElement(T element) {
    return indexOf(element);
  }

  /// Get last index of element
  int lastIndexOfElement(T element) {
    return lastIndexOf(element);
  }

  /// Get sublist
  List<T> subList(int start, [int? end]) {
    return sublist(start, end ?? length);
  }

  /// Get range of elements
  List<T> range(int start, [int? end]) {
    return subList(start, end ?? length);
  }

  /// Check if list is sorted
  bool isSorted([Comparator<T>? compare]) {
    final list = List<T>.from(this);
    if (compare != null) {
      list.sort(compare);
    } else {
      list.sort();
    }
    return listEquals(this, list);
  }

  /// Check if list is reversed
  bool isReversed() {
    final reversed = reversed.toList();
    return listEquals(this, reversed);
  }

  /// Get list as string representation
  String toStringList([String separator = ', ']) {
    return '[$join(separator)]';
  }
}

/// Extension on Map
extension MapExtensions<K, V> on Map<K, V> {
  /// Check if map is null or empty
  bool get isNullOrEmpty => isEmpty;

  /// Check if map is not null or empty
  bool get isNotNullOrNotEmpty => isNotEmpty;

  /// Get value or null
  V? getValueOrNull(K key) {
    return containsKey(key) ? this[key] : null;
  }

  /// Get value or default
  V getValueOrDefault(K key, V defaultValue) {
    return this[key] ?? defaultValue;
  }

  /// Check if map contains all keys
  bool containsAllKeys(Iterable<K> keys) {
    return keys.every((key) => containsKey(key));
  }

  /// Check if map contains any key
  bool containsAnyKey(Iterable<K> keys) {
    return keys.any((key) => containsKey(key));
  }

  /// Get all keys
  Iterable<K> get allKeys => keys;

  /// Get all values
    Iterable<V> get allValues => values;

  /// Get map with all entries filtered
    Map<K, V> where(bool Function(MapEntry<K, V> entry) test) {
      return Map.fromEntries(entries.where(test));
  }

  /// Get map with all keys filtered
    Map<K, V> whereKey(bool Function(K key) test) {
      return Map.fromEntries(entries.where((entry) => test(entry.key)));
    }

    /// Get map with all values filtered
    Map<K, V> whereValue(bool Function(V value) test) {
      return Map.fromEntries(entries.where((entry) => test(entry.value)));
    }

    /// Get map with all entries filtered
    Map<K, V> whereEntry(bool Function(MapEntry<K, V> entry) test) {
      return Map.fromEntries(entries.where(test));
    }

    /// Merge with another map
    Map<K, V> merge(Map<K, V> other) {
      final merged = Map<K, V>.from(this);
      other.forEach((key, value) => merged[key] = value);
      return merged;
    }

    /// Remove entries with given keys
    Map<K, V> removeKeys(Iterable<K> keys) {
      final map = Map<K, V>.from(this);
      for (final key in keys) {
        map.remove(key);
      }
      return map;
    }

    /// Keep only entries with given keys
    Map<K, V> keepKeys(Iterable<K> keys) {
      final map = Map<K, V>.from(this);
      map.removeWhere((key, value) => !keys.contains(key));
      return map;
    }

    /// Get map as string representation
    String toStringMap() {
      return entries.map((entry) => '${entry.key}: ${entry.value}').join(', ');
    }

    /// Get map as JSON string
    String toJsonString({bool indent = false}) {
      return const JsonEncoder.withIndent(indent).convert(this);
    }
}

/// Extension on Color
extension ColorExtensions on Color {
  /// Convert to hex string
  String toHex() {
    return '#${value.toRadixString(16).padLeft(2, '0').toUpperCase()}';
  }

  /// Get complementary color
  Color get complementary {
    final hsl = HSLColor.fromColor(this);
    final complementaryHsl = HSLColor(
      (hsl.hue + 180) % 360,
      hsl.saturation,
      hsl.lightness,
    );
    return complementaryHsl.toColor();
  }

  /// Get inverted color
  Color get inverted {
    return Color.fromARGB(
      255 - alpha,
      255 - red,
      255 - green,
      255 - blue,
    );
  }

  /// Lighten color by percentage
  Color lighten(double percentage) {
    final hsl = HSLColor.fromColor(this);
    final lightness = math.min(1.0, hsl.lightness + (1.0 - hsl.lightness) * percentage);
    return HSLColor(hsl.hue, hsl.saturation, lightness).toColor();
  }

  /// Darken color by percentage
  Color darken(double percentage) {
    final hsl = HSLColor.fromColor(this);
    final lightness = math.max(0.0, hsl.lightness - hsl.lightness * percentage);
    return HSLColor(hsl.hue, hsl.saturation, lightness).toColor();
  }

  /// Get color with opacity
  Color withOpacity(double opacity) {
    return withOpacity(opacity);
  }

  /// Check if color is light
  bool get isLight {
    return computeLuminance() > 0.5;
  }

    /// Check if color is dark
    bool get isDark {
      return computeLuminance() < 0.5;
    }

    /// Get brightness
    bool get isBright => computeLuminance() > 0.6;

    /// Get contrast ratio with another color
    double contrastWith(Color other) {
      final luminance1 = computeLuminance();
      final luminance2 = other.computeLuminance();
      return (luminance1 + 0.05) / (luminance2 + 0.05);
    }

    /// Check if color has sufficient contrast with another color
    bool hasContrastWith(Color other) {
      return contrastWith(other) >= 4.5;
    }

    /// Get readable text color for this background
    Color getReadableTextColor() {
      return isLight ? Colors.black : Colors.white;
    }

    /// Get hex color with opacity
    String toHexWithOpacity() {
      return '#${value.toRadixString(16).padLeft(8, '0').toUpperCase()}';
    }
}

/// Extension on BuildContext
extension BuildContextExtensions on BuildContext {
  /// Get screen size
  Size get screenSize => MediaQuery.of(this).size;

    /// Get screen width
    double get screenWidth => MediaQuery.of(this).size.width;

    /// Get screen height
    double get screenHeight => MediaQuery.of(this).size.height;

    /// Get device pixel ratio
    double get pixelRatio => MediaQuery.of(this).devicePixelRatio;

    /// Check if device is tablet
    bool get isTablet => MediaQuery.of(this).size.shortestSide >= 600;

    /// Check if device is mobile
    bool get isMobile => MediaQuery.of(this).size.shortestSide < 600;

    /// Check if device is desktop
    bool get isDesktop => MediaQuery.of(this).size.shortestSide >= 1200;

    /// Get theme
    ThemeData get theme => Theme.of(this);

    /// Get color scheme
    ColorScheme get colorScheme => Theme.of(this).colorScheme;

    /// Get text theme
    TextTheme get textTheme => Theme.of(this).textTheme;

    /// Get media query
    MediaQuery get mediaQuery => MediaQuery.of(this);

    /// Get safe area
    EdgeInsets get safeArea => MediaQuery.of(this).padding;

    /// Check if keyboard is visible
    bool get isKeyboardVisible => MediaQuery.of(this).viewInsets.bottom > 0;

    /// Get keyboard height
    double get keyboardHeight => MediaQuery.of(this).viewInsets.bottom;

    /// Get status bar height
    double get statusBarHeight => MediaQuery.of(this).padding.top;

    /// Get bottom navigation bar height
    double get bottomNavigationBarHeight => MediaQuery.of(this).padding.bottom;

    /// Get top padding
    double get topPadding => MediaQuery.of(this).padding.top;

    /// Get bottom padding
    double get bottomPadding => MediaQuery.of(this).padding.bottom;

    /// Show snackbar
    void showSnackBar(String message, {Color? backgroundColor, Color? textColor}) {
      ScaffoldMessenger.of(this).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: backgroundColor,
          textColor: textColor,
        ),
      );
    }

    /// Show dialog
    Future<T?> showDialog<T>({
      required Widget Function(BuildContext) builder,
      bool barrierDismissible = true,
    }) {
      return showDialog<T>(
        context: this,
        barrierDismissible: barrierDismissible,
        builder: builder,
      );
    }

    /// Show bottom sheet
    Future<T?> showBottomSheet<T>({
      required Widget Function(BuildContext) builder,
      bool isScrollControlled = true,
      bool enableDragHandle = true,
    }) {
      return showModalBottomSheet<T>(
        context: this,
        isScrollControlled: isScrollControlled,
        enableDragHandle: enableDragHandle,
        builder: builder,
      );
    }

    /// Navigate to named route
    void pushNamed(String routeName, {Object? arguments}) {
      Navigator.of(this).pushNamed(routeName, arguments: arguments);
    }

    /// Replace current route
    void pushReplacementNamed(String routeName, {Object? arguments}) {
      Navigator.of(this).pushReplacementNamed(routeName, arguments: arguments);
    }

    /// Pop current route
    void pop([Object? result]) {
      Navigator.of(this).pop(result);
    }

    /// Pop until route
    void popUntilNamed(String routeName) {
      Navigator.of(this).popUntilNamed(routeName);
    }

    /// Push and remove all previous routes
    void pushNamedAndRemoveUntil(String routeName, {Object? arguments}) {
      Navigator.of(this).pushNamedAndRemoveUntil(routeName, arguments: arguments);
    }

    /// Show loading dialog
    void showLoadingDialog({String message = 'Loading...'}) {
      showDialog(
        context: this,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            content: Row(
              children: [
                const CircularProgressIndicator(),
                const SizedBox(width: 16),
                Expanded(child: Text(message)),
              ],
            ),
          );
        },
      );
    }

    /// Show error dialog
    void showErrorDialog(String error, {String? title}) {
      showDialog(
        context: this,
        builder: (context) {
          return AlertDialog(
            title: title ?? 'Error',
            content: Text(error),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    }

    /// Show confirmation dialog
    Future<bool> showConfirmationDialog({
      String title = 'Confirm',
      String content = 'Are you sure?',
      String confirmText = 'Yes',
      String cancelText = 'No',
    }) {
      final result = await showDialog<bool>(
        context: this,
        builder: (context) {
          return AlertDialog(
            title: title,
            content: Text(content),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(cancelText),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(confirmText),
              ),
            ],
          );
        },
      );
      return result;
    }

    /// Show input dialog
    Future<String?> showInputDialog({
      String title = 'Input',
      String hintText = 'Enter text',
      String initialValue = '',
      String confirmText = 'OK',
      String cancelText = 'Cancel',
    }) {
      final controller = TextEditingController(text: initialValue);
      final result = await showDialog<String>(
        context: this,
        builder: (context) {
          return AlertDialog(
            title: title,
            content: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hintText,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(cancelText),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(controller.text),
                child: Text(confirmText),
              ),
            ],
          );
        },
      );
      return result;
    }
}
