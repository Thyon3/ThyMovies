import 'dart:core';
import 'dart:math' as math;

/// Comprehensive formatting utilities
/// 
/// This file provides various formatters for common data types
/// with customizable formatting options

class Formatters {
  // Private constructor to prevent instantiation
  Formatters._();

  /// Format currency
  static String formatCurrency(
    double amount, {
    String symbol = '\$',
    int decimalDigits = 2,
    bool showSymbol = true,
    bool symbolAtStart = true,
    String thousandsSeparator = ',',
    String decimalSeparator = '.',
    bool showNegativeSign = true,
    String? negativeSymbol,
  }) {
    final isNegative = amount < 0;
    final absoluteAmount = amount.abs();

    // Format the number
    final formattedNumber = formatNumber(
      absoluteAmount,
      decimalDigits: decimalDigits,
      thousandsSeparator: thousandsSeparator,
      decimalSeparator: decimalSeparator,
    );

    // Add symbol
    String result = formattedNumber;
    if (showSymbol) {
      if (symbolAtStart) {
        result = '$symbol$formattedNumber';
      } else {
        result = '$formattedNumber$symbol';
      }
    }

    // Add negative sign
    if (isNegative && showNegativeSign) {
      final negSymbol = negativeSymbol ?? '-';
      if (symbolAtStart) {
        result = '$negSymbol$result';
      } else {
        result = '${result.substring(0, result.length - symbol.length)}$negSymbol${result.substring(result.length - symbol.length)}';
      }
    }

    return result;
  }

  /// Format number
  static String formatNumber(
    double number, {
    int decimalDigits = 2,
    String thousandsSeparator = ',',
    String decimalSeparator = '.',
    bool showNegativeSign = true,
    String? negativeSymbol,
  }) {
    final isNegative = number < 0;
    final absoluteNumber = number.abs();

    // Round to specified decimal places
    final rounded = absoluteNumber.toStringAsFixed(decimalDigits);

    // Split into integer and decimal parts
    final parts = rounded.split('.');
    String integerPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '';

    // Add thousands separator
    if (thousandsSeparator.isNotEmpty) {
      final buffer = StringBuffer();
      for (int i = 0; i < integerPart.length; i++) {
        if (i > 0 && (integerPart.length - i) % 3 == 0) {
          buffer.write(thousandsSeparator);
        }
        buffer.write(integerPart[i]);
      }
      integerPart = buffer.toString();
    }

    // Combine parts
    String result = integerPart;
    if (decimalDigits > 0) {
      result += decimalSeparator + decimalPart;
    }

    // Add negative sign
    if (isNegative && showNegativeSign) {
      final negSymbol = negativeSymbol ?? '-';
      result = '$negSymbol$result';
    }

    return result;
  }

  /// Format percentage
  static String formatPercentage(
    double value, {
    int decimalDigits = 1,
    bool showPercentSymbol = true,
    bool multiplyBy100 = true,
    String percentSymbol = '%',
  }) {
    final percentage = multiplyBy100 ? value * 100 : value;
    final formatted = formatNumber(percentage, decimalDigits: decimalDigits);
    return showPercentSymbol ? '$formatted$percentSymbol' : formatted;
  }

  /// Format phone number
  static String formatPhoneNumber(
    String phoneNumber, {
    String countryCode = '+1',
    String format = '(xxx) xxx-xxxx',
    bool showCountryCode = true,
  }) {
    // Remove all non-numeric characters
    final cleanNumber = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');

    // Remove country code if present
    String number = cleanNumber;
    if (cleanNumber.startsWith(countryCode.replaceAll(RegExp(r'[^0-9]'), ''))) {
      number = cleanNumber.substring(countryCode.length);
    }

    // Format based on length
    if (number.length == 10) {
      final formatted = format
          .replaceAll('x', '0')
          .replaceAll('0', 'x')
          .replaceAll('x', '')
          .replaceAll('x', 'x');

      // Replace x's with actual digits
      int digitIndex = 0;
      String result = format;
      for (int i = 0; i < result.length && digitIndex < number.length; i++) {
        if (result[i] == 'x') {
          result = result.substring(0, i) + number[digitIndex] + result.substring(i + 1);
          digitIndex++;
        }
      }

      return showCountryCode ? '$countryCode $result' : result;
    }

    // Return original if can't format
    return phoneNumber;
  }

  /// Format date
  static String formatDate(
    DateTime date, {
    String format = 'dd/MM/yyyy',
    String? locale,
  }) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    final second = date.second.toString().padLeft(2, '0');

    String result = format
        .replaceAll('dd', day)
        .replaceAll('MM', month)
        .replaceAll('yyyy', year)
        .replaceAll('yy', year.substring(2))
        .replaceAll('HH', hour)
        .replaceAll('mm', minute)
        .replaceAll('ss', second);

    return result;
  }

  /// Format time
  static String formatTime(
    DateTime date, {
    bool showSeconds = false,
    bool use24HourFormat = true,
    String? locale,
  }) {
    if (use24HourFormat) {
      final hour = date.hour.toString().padLeft(2, '0');
      final minute = date.minute.toString().padLeft(2, '0');
      final second = date.second.toString().padLeft(2, '0');

      if (showSeconds) {
        return '$hour:$minute:$second';
      } else {
        return '$hour:$minute';
      }
    } else {
      int hour = date.hour;
      final minute = date.minute.toString().padLeft(2, '0');
      final second = date.second.toString().padLeft(2, '0');
      final period = hour >= 12 ? 'PM' : 'AM';
      
      if (hour > 12) hour -= 12;
      if (hour == 0) hour = 12;

      hour = hour.toString().padLeft(2, '0');

      if (showSeconds) {
        return '$hour:$minute:$second $period';
      } else {
        return '$hour:$minute $period';
      }
    }
  }

  /// Format relative time
  static String formatRelativeTime(
    DateTime date, {
    bool includeTime = true,
    bool includeSeconds = false,
    String? locale,
  }) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return years == 1 ? '1 year ago' : '$years years ago';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return months == 1 ? '1 month ago' : '$months months ago';
    } else if (difference.inDays > 0) {
      final days = difference.inDays;
      return days == 1 ? '1 day ago' : '$days days ago';
    } else if (difference.inHours > 0) {
      final hours = difference.inHours;
      return hours == 1 ? '1 hour ago' : '$hours hours ago';
    } else if (difference.inMinutes > 0) {
      final minutes = difference.inMinutes;
      return minutes == 1 ? '1 minute ago' : '$minutes minutes ago';
    } else if (includeSeconds && difference.inSeconds > 0) {
      final seconds = difference.inSeconds;
      return seconds == 1 ? '1 second ago' : '$seconds seconds ago';
    } else {
      return 'Just now';
    }
  }

  /// Format duration
  static String formatDuration(
    Duration duration, {
    bool showSeconds = true,
    bool showMilliseconds = false,
    String separator = ':',
    bool showHours = true,
    bool showDays = false,
  }) {
    String result = '';

    if (showDays && duration.inDays > 0) {
      result += '${duration.inDays}$separator';
    }

    if (showHours) {
      final hours = duration.inHours % (showDays ? 24 : 24);
      result += '${hours.toString().padLeft(2, '0')}$separator';
    }

    final minutes = duration.inMinutes % 60;
    result += '${minutes.toString().padLeft(2, '0')}$separator';

    if (showSeconds) {
      final seconds = duration.inSeconds % 60;
      result += '${seconds.toString().padLeft(2, '0')}';
    }

    if (showMilliseconds) {
      final milliseconds = duration.inMilliseconds % 1000;
      result += '.$milliseconds';
    }

    return result;
  }

  /// Format file size
  static String formatFileSize(
    int bytes, {
    int decimalDigits = 2,
    String separator = ' ',
    bool useBinaryUnits = false,
  }) {
    if (bytes == 0) return '0${separator}B';

    final units = useBinaryUnits
        ? ['B', 'KiB', 'MiB', 'GiB', 'TiB', 'PiB', 'EiB', 'ZiB', 'YiB']
        : ['B', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'];

    final base = useBinaryUnits ? 1024 : 1000;
    final exponent = (math.log(bytes) / math.log(base)).floor();
    final value = bytes / math.pow(base, exponent);

    return '${value.toStringAsFixed(decimalDigits)}${separator}${units[exponent]}';
  }

  /// Format bytes
  static String formatBytes(
    int bytes, {
    int decimalDigits = 2,
    String separator = ' ',
  }) {
    return formatFileSize(bytes, decimalDigits: decimalDigits, separator: separator);
  }

  /// Format address
  static String formatAddress({
    String? street,
    String? city,
    String? state,
    String? zipCode,
    String? country,
    String separator = ', ',
    bool includeCountry = true,
  }) {
    final parts = <String>[];

    if (street != null && street.isNotEmpty) parts.add(street);
    if (city != null && city.isNotEmpty) parts.add(city);
    if (state != null && state.isNotEmpty) parts.add(state);
    if (zipCode != null && zipCode.isNotEmpty) parts.add(zipCode);
    if (includeCountry && country != null && country.isNotEmpty) parts.add(country);

    return parts.join(separator);
  }

  /// Format name
  static String formatName(
    String firstName,
    String lastName, {
    String? middleName,
    String? title,
    String? suffix,
    bool capitalize = true,
    String separator = ' ',
  }) {
    final parts = <String>[];

    if (title != null && title.isNotEmpty) parts.add(title);
    
    if (capitalize) {
      if (firstName.isNotEmpty) parts.add(firstName.capitalizeFirst());
      if (middleName != null && middleName.isNotEmpty) parts.add(middleName.capitalizeFirst());
      if (lastName.isNotEmpty) parts.add(lastName.capitalizeFirst());
    } else {
      if (firstName.isNotEmpty) parts.add(firstName);
      if (middleName != null && middleName.isNotEmpty) parts.add(middleName);
      if (lastName.isNotEmpty) parts.add(lastName);
    }
    
    if (suffix != null && suffix.isNotEmpty) parts.add(suffix);

    return parts.join(separator);
  }

  /// Format credit card
  static String formatCreditCard(
    String cardNumber, {
    String separator = ' ',
    bool maskDigits = false,
    int visibleDigits = 4,
    String maskChar = '•',
  }) {
    // Remove all non-numeric characters
    final cleanNumber = cardNumber.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleanNumber.length < 16) return cardNumber;

    // Group digits in fours
    final groups = <String>[];
    for (int i = 0; i < cleanNumber.length; i += 4) {
      final group = cleanNumber.substring(i, math.min(i + 4, cleanNumber.length));
      groups.add(group);
    }

    if (maskDigits) {
      // Mask all but last group
      for (int i = 0; i < groups.length - 1; i++) {
        groups[i] = maskChar * groups[i].length;
      }
      
      // Show only specified digits in last group
      final lastGroup = groups.last;
      if (lastGroup.length > visibleDigits) {
        final visible = lastGroup.substring(lastGroup.length - visibleDigits);
        final masked = maskChar * (lastGroup.length - visibleDigits);
        groups[groups.length - 1] = masked + visible;
      }
    }

    return groups.join(separator);
  }

  /// Format SSN
  static String formatSSN(
    String ssn, {
    String separator = '-',
    bool maskDigits = false,
    String maskChar = '•',
  }) {
    // Remove all non-numeric characters
    final cleanNumber = ssn.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleanNumber.length != 9) return ssn;

    final area = cleanNumber.substring(0, 3);
    final group = cleanNumber.substring(3, 5);
    final serial = cleanNumber.substring(5, 9);

    if (maskDigits) {
      return '$maskChar$maskChar$maskChar$separator$maskChar$maskChar$separator$serial';
    }

    return '$area$separator$group$separator$serial';
  }

  /// Format text with truncation
  static String formatText(
    String text, {
    int maxLength = 50,
    String suffix = '...',
    bool preserveWords = true,
  }) {
    if (text.length <= maxLength) return text;

    if (preserveWords) {
      final truncated = text.substring(0, maxLength);
      final lastSpace = truncated.lastIndexOf(' ');
      if (lastSpace > 0) {
        return truncated.substring(0, lastSpace) + suffix;
      }
    }

    return text.substring(0, maxLength) + suffix;
  }

  /// Format text with capitalization
  static String formatTextCapitalization(
    String text, {
    TextCapitalizationType type = TextCapitalizationType.sentences,
  }) {
    switch (type) {
      case TextCapitalizationType.sentences:
        return text.split('. ').map((sentence) {
          if (sentence.isEmpty) return sentence;
          return sentence[0].toUpperCase() + sentence.substring(1);
        }).join('. ');
      case TextCapitalizationType.words:
        return text.split(' ').map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1);
        }).join(' ');
      case TextCapitalizationType.characters:
        return text.toUpperCase();
      case TextCapitalizationType.title:
        return text.split(' ').map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1);
        }).join(' ');
    }
  }

  /// Format URL
  static String formatUrl(
    String url, {
    bool showProtocol = true,
    bool showTrailingSlash = false,
    bool lowercase = false,
  }) {
    if (lowercase) url = url.toLowerCase();

    if (!showProtocol && url.startsWith('http://')) {
      url = url.substring(7);
    } else if (!showProtocol && url.startsWith('https://')) {
      url = url.substring(8);
    }

    if (!showTrailingSlash && url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }

    return url;
  }

  /// Format email
  static String formatEmail(
    String email, {
    bool lowercase = false,
    bool trim = true,
  }) {
    if (trim) email = email.trim();
    if (lowercase) email = email.toLowerCase();
    return email;
  }

  /// Format list
  static String formatList(
    List<String> items, {
    String separator = ', ',
    String lastSeparator = ' and ',
    bool useOxfordComma = true,
  }) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items.first;

    if (items.length == 2) {
      return items.join(lastSeparator);
    }

    final allButLast = items.sublist(0, items.length - 1);
    final last = items.last;

    final comma = useOxfordComma ? separator : '';
    return '${allButLast.join(separator)}$comma$lastSeparator$last';
  }

  /// Format range
  static String formatRange(
    dynamic start,
    dynamic end, {
    String separator = ' - ',
    bool showBoth = true,
    String? sameValue,
    String? emptyValue,
  }) {
    if (start == null && end == null) {
      return emptyValue ?? '';
    }

    if (start == end || !showBoth) {
      return sameValue ?? start.toString();
    }

    return '$start$separator$end';
  }

  /// Format temperature
  static String formatTemperature(
    double temperature, {
    TemperatureUnit unit = TemperatureUnit.celsius,
    int decimalDigits = 1,
    bool showUnit = true,
    String? customUnit,
  }) {
    double temp = temperature;
    String unitSymbol = '';

    switch (unit) {
      case TemperatureUnit.celsius:
        unitSymbol = '°C';
        break;
      case TemperatureUnit.fahrenheit:
        temp = (temperature * 9 / 5) + 32;
        unitSymbol = '°F';
        break;
      case TemperatureUnit.kelvin:
        temp = temperature + 273.15;
        unitSymbol = 'K';
        break;
    }

    final formatted = formatNumber(temp, decimalDigits: decimalDigits);
    final displayUnit = customUnit ?? unitSymbol;

    return showUnit ? '$formatted$displayUnit' : formatted;
  }

  /// Format weight
  static String formatWeight(
    double weight, {
    WeightUnit unit = WeightUnit.kilograms,
    int decimalDigits = 2,
    bool showUnit = true,
    String? customUnit,
  }) {
    double w = weight;
    String unitSymbol = '';

    switch (unit) {
      case WeightUnit.kilograms:
        unitSymbol = 'kg';
        break;
      case WeightUnit.pounds:
        w = weight * 2.20462;
        unitSymbol = 'lbs';
        break;
      case WeightUnit.grams:
        w = weight * 1000;
        unitSymbol = 'g';
        break;
      case WeightUnit.ounces:
        w = weight * 35.274;
        unitSymbol = 'oz';
        break;
    }

    final formatted = formatNumber(w, decimalDigits: decimalDigits);
    final displayUnit = customUnit ?? unitSymbol;

    return showUnit ? '$formatted $displayUnit' : formatted;
  }

  /// Format distance
  static String formatDistance(
    double distance, {
    DistanceUnit unit = DistanceUnit.kilometers,
    int decimalDigits = 2,
    bool showUnit = true,
    String? customUnit,
  }) {
    double d = distance;
    String unitSymbol = '';

    switch (unit) {
      case DistanceUnit.kilometers:
        unitSymbol = 'km';
        break;
      case DistanceUnit.miles:
        d = distance * 0.621371;
        unitSymbol = 'mi';
        break;
      case DistanceUnit.meters:
        d = distance * 1000;
        unitSymbol = 'm';
        break;
      case DistanceUnit.feet:
        d = distance * 3280.84;
        unitSymbol = 'ft';
        break;
    }

    final formatted = formatNumber(d, decimalDigits: decimalDigits);
    final displayUnit = customUnit ?? unitSymbol;

    return showUnit ? '$formatted $displayUnit' : formatted;
  }

  /// Format speed
  static String formatSpeed(
    double speed, {
    SpeedUnit unit = SpeedUnit.kilometersPerHour,
    int decimalDigits = 1,
    bool showUnit = true,
    String? customUnit,
  }) {
    double s = speed;
    String unitSymbol = '';

    switch (unit) {
      case SpeedUnit.kilometersPerHour:
        unitSymbol = 'km/h';
        break;
      case SpeedUnit.milesPerHour:
        s = speed * 0.621371;
        unitSymbol = 'mph';
        break;
      case SpeedUnit.metersPerSecond:
        s = speed * 1000 / 3600;
        unitSymbol = 'm/s';
        break;
      case SpeedUnit.knots:
        s = speed * 0.539957;
        unitSymbol = 'knots';
        break;
    }

    final formatted = formatNumber(s, decimalDigits: decimalDigits);
    final displayUnit = customUnit ?? unitSymbol;

    return showUnit ? '$formatted $displayUnit' : formatted;
  }

  /// Format rating
  static String formatRating(
    double rating, {
    int maxRating = 5,
    int decimalDigits = 1,
    bool showMax = true,
    String? customSymbol,
  }) {
    final symbol = customSymbol ?? '★';
    final formatted = formatNumber(rating, decimalDigits: decimalDigits);
    return showMax ? '$formatted/$maxRating$symbol' : '$formatted$symbol';
  }

  /// Format progress
  static String formatProgress(
    double progress, {
    int decimalDigits = 1,
    bool showPercent = true,
    String? customSymbol,
  }) {
    final clampedProgress = progress.clamp(0.0, 1.0);
    final percentage = clampedProgress * 100;
    final formatted = formatNumber(percentage, decimalDigits: decimalDigits);
    final symbol = customSymbol ?? '%';
    return showPercent ? '$formatted$symbol' : formatted;
  }

  /// Format ratio
  static String formatRatio(
    int numerator,
    int denominator, {
    String separator = ':',
    bool simplify = true,
  }) {
    if (simplify) {
      final gcd = _calculateGCD(numerator, denominator);
      return '${numerator ~/ gcd}$separator${denominator ~/ gcd}';
    }
    return '$numerator$separator$denominator';
  }

  /// Calculate greatest common divisor
  static int _calculateGCD(int a, int b) {
    while (b != 0) {
      final temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }

  /// Format ordinal number
  static String formatOrdinal(int number) {
    if (number % 100 >= 11 && number % 100 <= 13) {
      return '${number}th';
    }
    
    switch (number % 10) {
      case 1:
        return '${number}st';
      case 2:
        return '${number}nd';
      case 3:
        return '${number}rd';
      default:
        return '${number}th';
    }
  }

  /// Format Roman numeral
  static String formatRomanNumeral(int number) {
    if (number <= 0 || number > 3999) return number.toString();

    final romanNumerals = [
      {'value': 1000, 'symbol': 'M'},
      {'value': 900, 'symbol': 'CM'},
      {'value': 500, 'symbol': 'D'},
      {'value': 400, 'symbol': 'CD'},
      {'value': 100, 'symbol': 'C'},
      {'value': 90, 'symbol': 'XC'},
      {'value': 50, 'symbol': 'L'},
      {'value': 40, 'symbol': 'XL'},
      {'value': 10, 'symbol': 'X'},
      {'value': 9, 'symbol': 'IX'},
      {'value': 5, 'symbol': 'V'},
      {'value': 4, 'symbol': 'IV'},
      {'value': 1, 'symbol': 'I'},
    ];

    String result = '';
    int remaining = number;

    for (final numeral in romanNumerals) {
      final value = numeral['value'] as int;
      final symbol = numeral['symbol'] as String;
      
      while (remaining >= value) {
        result += symbol;
        remaining -= value;
      }
    }

    return result;
  }

  /// Format scientific notation
  static String formatScientific(double number, {int decimalDigits = 2}) {
    return number.toStringAsExponential(decimalDigits);
  }

  /// Format binary
  static String formatBinary(int number) {
    return number.toRadixString(2);
  }

  /// Format hexadecimal
  static String formatHexadecimal(int number, {bool prefix = true}) {
    final hex = number.toRadixString(16).toUpperCase();
    return prefix ? '0x$hex' : hex;
  }

  /// Format octal
  static String formatOctal(int number, {bool prefix = true}) {
    final octal = number.toRadixString(8);
    return prefix ? '0$octal' : octal;
  }
}

/// Text capitalization type enum
enum TextCapitalizationType {
  sentences,
  words,
  characters,
  title,
}

/// Temperature unit enum
enum TemperatureUnit {
  celsius,
  fahrenheit,
  kelvin,
}

/// Weight unit enum
enum WeightUnit {
  kilograms,
  pounds,
  grams,
  ounces,
}

/// Distance unit enum
enum DistanceUnit {
  kilometers,
  miles,
  meters,
  feet,
}

/// Speed unit enum
enum SpeedUnit {
  kilometersPerHour,
  milesPerHour,
  metersPerSecond,
  knots,
}

/// Extension methods for String formatting
extension StringFormattingExtensions on String {
  /// Capitalize first letter
  String capitalizeFirst() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Capitalize all words
  String capitalizeWords() {
    return split(' ').map((word) => word.capitalizeFirst()).join(' ');
  }

  /// Truncate to specified length
  String truncate(int length, {String suffix = '...'}) {
    return Formatters.formatText(this, maxLength: length, suffix: suffix);
  }

  /// Format as currency
  String formatAsCurrency({String symbol = '\$'}) {
    try {
      final number = double.parse(this);
      return Formatters.formatCurrency(number, symbol: symbol);
    } catch (e) {
      return this;
    }
  }

  /// Format as percentage
  String formatAsPercentage({int decimalDigits = 1}) {
    try {
      final number = double.parse(this);
      return Formatters.formatPercentage(number, decimalDigits: decimalDigits);
    } catch (e) {
      return this;
    }
  }

  /// Format as phone number
  String formatAsPhoneNumber({String countryCode = '+1'}) {
    return Formatters.formatPhoneNumber(this, countryCode: countryCode);
  }

  /// Format as URL
  String formatAsUrl({bool showProtocol = true}) {
    return Formatters.formatUrl(this, showProtocol: showProtocol);
  }

  /// Format as email
  String formatAsEmail({bool lowercase = false}) {
    return Formatters.formatEmail(this, lowercase: lowercase);
  }

  /// Remove HTML tags
  String removeHtmlTags() {
    return replaceAll(RegExp(r'<[^>]*>'), '');
  }

  /// Convert to camel case
  String toCamelCase() {
    return split('_').map((word) => word.toLowerCase()).skip(1).map((word) {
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

  /// Convert to kebab case
  String toKebabCase() {
    return toSnakeCase().replaceAll('_', '-');
  }

  /// Convert to title case
  String toTitleCase() {
    return Formatters.formatTextCapitalization(this, type: TextCapitalizationType.title);
  }

  /// Convert to sentence case
  String toSentenceCase() {
    return Formatters.formatTextCapitalization(this, type: TextCapitalizationType.sentences);
  }

  /// Convert to upper case
  String toUpperCase() {
    return Formatters.formatTextCapitalization(this, type: TextCapitalizationType.characters);
  }

  /// Convert to lower case
  String toLowerCase() {
    return toLowerCase();
  }

  /// Check if string is a valid URL
  bool get isValidUrl {
    try {
      final uri = Uri.parse(this);
      return uri.hasScheme && (uri.hasAuthority || uri.path.isNotEmpty);
    } catch (e) {
      return false;
    }
  }

  /// Check if string is a valid email
  bool get isValidEmail {
    return RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(this);
  }

  /// Check if string is a valid phone number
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

  /// Extract numbers from string
  String extractNumbers() {
    return replaceAll(RegExp(r'[^0-9]'), '');
  }

  /// Mask sensitive information
  String maskSensitive({int visible = 4, String mask = '•'}) {
    if (length <= visible) return this;
    return '${substring(0, visible)}${mask * (length - visible)}';
  }

  /// Generate hash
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

  /// Get file extension
  String getFileExtension() {
    final lastDot = lastIndexOf('.');
    return lastDot != -1 ? substring(lastDot + 1) : '';
  }

  /// Get file name without extension
  String getFileNameWithoutExtension() {
    final lastDot = lastIndexOf('.');
    return lastDot != -1 ? substring(0, lastDot) : this;
  }

  /// Check if string has valid file extension
  bool hasValidFileExtension(List<String> validExtensions) {
    final extension = getFileExtension().toLowerCase();
    return validExtensions.contains(extension);
  }

  /// Convert to safe filename
  String toSafeFilename() {
    return replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .toLowerCase();
  }

  /// Count words
  int get wordCount {
    if (isEmpty) return 0;
    return split(RegExp(r'\s+')).where((word) => word.isNotEmpty).length;
  }

  /// Count characters (excluding spaces)
  int get characterCount {
    return replaceAll(' ', '').length;
  }

  /// Count lines
  int get lineCount {
    if (isEmpty) return 0;
    return split('\n').length;
  }

  /// Reverse string
  String reverse() {
    return split('').reversed.join('');
  }

  /// Check if string is palindrome
  bool get isPalindrome {
    final clean = replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toLowerCase();
    return clean == clean.reverse();
  }

  /// Check if string is pangram
  bool get isPangram {
    final letters = 'abcdefghijklmnopqrstuvwxyz'.split('');
    final clean = replaceAll(RegExp(r'[^a-zA-Z]'), '').toLowerCase();
    return letters.every((letter) => clean.contains(letter));
  }

  /// Generate acronym
  String get acronym {
    return split(' ').map((word) => word.isNotEmpty ? word[0].toUpperCase() : '').join();
  }

  /// Check if string is anagram of another
  bool isAnagram(String other) {
    final sortedThis = split('').sorted().join('');
    final sortedOther = other.split('').sorted().join('');
    return sortedThis == sortedOther;
  }

  /// Calculate Levenshtein distance to another string
  int levenshteinDistance(String other) {
    if (this == other) return 0;
    if (this.isEmpty) return other.length;
    if (other.isEmpty) return this.length;

    final matrix = List.generate(
      this.length + 1,
      (i) => List.generate(other.length + 1, (j) => 0),
    );

    for (int i = 0; i <= this.length; i++) {
      matrix[i][0] = i;
    }
    for (int j = 0; j <= other.length; j++) {
      matrix[0][j] = j;
    }

    for (int i = 1; i <= this.length; i++) {
      for (int j = 1; j <= other.length; j++) {
        final cost = this[i - 1] == other[j - 1] ? 0 : 1;
        matrix[i][j] = [
          matrix[i - 1][j] + 1, // deletion
          matrix[i][j - 1] + 1, // insertion
          matrix[i - 1][j - 1] + cost, // substitution
        ].reduce(math.min);
      }
    }

    return matrix[this.length][other.length];
  }

  /// Calculate similarity ratio to another string (0-1)
  double similarityTo(String other) {
    final distance = levenshteinDistance(other);
    final maxLength = math.max(this.length, other.length);
    return maxLength == 0 ? 1.0 : (maxLength - distance) / maxLength;
  }

  /// Find and replace all occurrences
  String replaceAllOccurrences(String pattern, String replacement) {
    return replaceAll(RegExp(pattern), replacement);
  }

  /// Find and replace first occurrence
  String replaceFirstOccurrence(String pattern, String replacement) {
    return replaceFirst(RegExp(pattern), replacement);
  }

  /// Find and replace last occurrence
  String replaceLastOccurrence(String pattern, String replacement) {
    final index = lastIndexOf(pattern);
    if (index == -1) return this;
    return '${substring(0, index)}$replacement${substring(index + pattern.length)}';
  }

  /// Count occurrences of a substring
  int countOccurrences(String substring) {
    int count = 0;
    int index = 0;
    
    while ((index = indexOf(substring, index)) != -1) {
      count++;
      index += substring.length;
    }
    
    return count;
  }

  /// Split string into chunks of specified size
  List<String> chunk(int size) {
    if (size <= 0) return [this];
    
    final chunks = <String>[];
    for (int i = 0; i < length; i += size) {
      chunks.add(substring(i, math.min(i + size, length)));
    }
    
    return chunks;
  }

  /// Pad string to specified length
  String pad(int length, {String padWith = ' ', bool padLeft = true}) {
    if (length <= this.length) return this;
    
    final padding = padWith * (length - this.length);
    return padLeft ? '$padding$this' : '$this$padding';
  }

  /// Pad string on both sides
  String padBoth(int length, {String padWith = ' '}) {
    if (length <= this.length) return this;
    
    final totalPadding = length - this.length;
    final leftPadding = padWith * (totalPadding ~/ 2);
    final rightPadding = padWith * (totalPadding - leftPadding.length);
    
    return '$leftPadding$this$rightPadding';
  }

  /// Center string in field of specified width
  String center(int width, {String padWith = ' '}) {
    return padBoth(width, padWith: padWith);
  }

  /// Left align string in field of specified width
  String leftAlign(int width, {String padWith = ' '}) {
    return pad(width, padWith: padWith, padLeft: false);
  }

  /// Right align string in field of specified width
  String rightAlign(int width, {String padWith = ' '}) {
    return pad(width, padWith: padWith, padLeft: true);
  }
}

/// Extension methods for List formatting
extension ListFormattingExtensions<T> on List<T> {
  /// Join elements into string with separator
  String joinWithSeparator(String separator) {
    return join(separator);
  }

  /// Join elements into string with last separator
  String joinWithLastSeparator(String separator, String lastSeparator) {
    if (length <= 1) return join(separator);
    
    final allButLast = sublist(0, length - 1);
    final last = this.last;
    
    return '${allButLast.join(separator)}$lastSeparator$last';
  }

  /// Join elements into string with Oxford comma
  String joinWithOxfordComma(String separator = ', ', String lastSeparator = ' and ') {
    if (length <= 1) return join(separator);
    
    final allButLast = sublist(0, length - 1);
    final last = this.last;
    
    return '${allButLast.join(separator)}$separator$lastSeparator$last';
  }

  /// Convert to string representation
  String toStringList([String separator = ', ']) {
    return '[$join(separator)]';
  }

  /// Check if list is sorted
  bool isSorted([Comparator<T>? compare]) {
    final list = List<T>.from(this);
    if (compare != null) {
      list.sort(compare);
    } else {
      list.sort();
    }
    return this.toString() == list.toString();
  }

  /// Check if list is reversed
  bool isReversed() {
    final reversed = reversed.toList();
    return this.toString() == reversed.toString();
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
    return take(math.min(n, length)).toList();
  }

  /// Take last n elements
  List<T> takeLast(int n) {
    return skip(math.max(0, length - n)).toList();
  }

  /// Skip first n elements
  List<T> skipFirst(int n) {
    return skip(n).toList();
  }

  /// Skip last n elements
  List<T> skipLast(int n) {
    return take(math.max(0, length - n)).toList();
  }
}
