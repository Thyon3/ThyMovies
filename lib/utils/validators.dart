import 'dart:core';
import 'package:flutter/material.dart';

/// Comprehensive validation utilities
/// 
/// This file provides various validators for common input types
/// with detailed error messages and customizable rules

class Validators {
  // Private constructor to prevent instantiation
  Validators._();

  /// Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    if (value.length > 254) {
      return 'Email address is too long';
    }

    if (value.startsWith('.') || value.endsWith('.')) {
      return 'Email address cannot start or end with a dot';
    }

    if (value.contains('..')) {
      return 'Email address cannot contain consecutive dots';
    }

    return null;
  }

  /// Password validation
  static String? validatePassword(String? value, {
    int minLength = 8,
    int maxLength = 128,
    bool requireUppercase = true,
    bool requireLowercase = true,
    bool requireNumbers = true,
    bool requireSpecialChars = true,
    List<String>? allowedSpecialChars,
  }) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < minLength) {
      return 'Password must be at least $minLength characters long';
    }

    if (value.length > maxLength) {
      return 'Password must be less than $maxLength characters long';
    }

    if (requireUppercase && !value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }

    if (requireLowercase && !value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter';
    }

    if (requireNumbers && !value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number';
    }

    if (requireSpecialChars) {
      final specialChars = allowedSpecialChars ?? ['!', '@', '#', '$', '%', '^', '&', '*', '(', ')', '-', '+', '=', '[', ']', '{', '}', '|', '\\', ':', ';', '"', "'", '<', '>', ',', '.', '?', '/', '~', '`'];
      final specialCharPattern = '[${RegExp.escape(specialChars.join())}]';
      
      if (!value.contains(RegExp(specialCharPattern))) {
        return 'Password must contain at least one special character';
      }
    }

    return null;
  }

  /// Username validation
  static String? validateUsername(String? value, {
    int minLength = 3,
    int maxLength = 30,
    bool allowUnderscore = true,
    bool allowNumbers = true,
    bool allowDots = false,
    bool allowHyphens = false,
  }) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }

    if (value.length < minLength) {
      return 'Username must be at least $minLength characters long';
    }

    if (value.length > maxLength) {
      return 'Username must be less than $maxLength characters long';
    }

    if (value.startsWith('_') || value.startsWith('.') || value.startsWith('-')) {
      return 'Username cannot start with special characters';
    }

    if (value.endsWith('_') || value.endsWith('.') || value.endsWith('-')) {
      return 'Username cannot end with special characters';
    }

    String pattern = r'^[a-zA-Z';
    if (allowNumbers) pattern += r'0-9';
    if (allowUnderscore) pattern += r'_';
    if (allowDots) pattern += r'\.';
    if (allowHyphens) pattern += r'-';
    pattern += r']+$';

    if (!RegExp(pattern).hasMatch(value)) {
      return 'Username contains invalid characters';
    }

    if (value.contains('__') || value.contains('..') || value.contains('--')) {
      return 'Username cannot contain consecutive special characters';
    }

    return null;
  }

  /// Phone number validation
  static String? validatePhone(String? value, {
    List<String>? countryCodes,
    bool allowInternational = true,
    int minLength = 10,
    int maxLength = 15,
  }) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    // Remove all non-numeric characters
    final cleanPhone = value.replaceAll(RegExp(r'[^0-9+]'), '');

    if (cleanPhone.isEmpty) {
      return 'Please enter a valid phone number';
    }

    if (cleanPhone.length < minLength) {
      return 'Phone number must be at least $minLength digits';
    }

    if (cleanPhone.length > maxLength) {
      return 'Phone number must be less than $maxLength digits';
    }

    if (allowInternational && cleanPhone.startsWith('+')) {
      if (cleanPhone.length < 8) {
        return 'International phone number is too short';
      }
    } else if (!allowInternational && cleanPhone.startsWith('+')) {
      return 'International phone numbers are not allowed';
    }

    // Basic phone number pattern
    final phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');
    if (!phoneRegex.hasMatch(cleanPhone)) {
      return 'Please enter a valid phone number';
    }

    return null;
  }

  /// Name validation
  static String? validateName(String? value, {
    String fieldName = 'Name',
    int minLength = 2,
    int maxLength = 50,
    bool allowSpaces = true,
    bool allowHyphens = true,
    bool allowApostrophes = true,
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    if (value.length < minLength) {
      return '$fieldName must be at least $minLength characters long';
    }

    if (value.length > maxLength) {
      return '$fieldName must be less than $maxLength characters long';
    }

    String pattern = r'^[a-zA-Z';
    if (allowSpaces) pattern += r' ';
    if (allowHyphens) pattern += r'-';
    if (allowApostrophes) pattern += r'\'';
    pattern += r']+$';

    if (!RegExp(pattern).hasMatch(value)) {
      return '$fieldName contains invalid characters';
    }

    if (value.startsWith(' ') || value.endsWith(' ')) {
      return '$fieldName cannot start or end with spaces';
    }

    if (value.contains('  ')) {
      return '$fieldName cannot contain consecutive spaces';
    }

    return null;
  }

  /// URL validation
  static String? validateUrl(String? value, {
    bool requireHttps = false,
    List<String>? allowedSchemes,
    List<String>? allowedDomains,
  }) {
    if (value == null || value.isEmpty) {
      return 'URL is required';
    }

    try {
      final uri = Uri.parse(value);

      if (!uri.hasScheme) {
        return 'URL must include a scheme (http:// or https://)';
      }

      if (requireHttps && uri.scheme != 'https') {
        return 'URL must use HTTPS';
      }

      if (allowedSchemes != null && !allowedSchemes.contains(uri.scheme)) {
        return 'URL scheme is not allowed';
      }

      if (!uri.hasAuthority) {
        return 'URL must include a domain';
      }

      if (allowedDomains != null && !allowedDomains.contains(uri.host)) {
        return 'Domain is not allowed';
      }

      // Additional validation for common URL patterns
      if (!RegExp(r'^https?://(?:[-\w.])+(?:\:[0-9]+)?(?:/(?:[\w/_.])*(?:\?(?:[\w&=%.])*)?(?:\#(?:[\w.])*)?)?$').hasMatch(value)) {
        return 'Please enter a valid URL';
      }

    } catch (e) {
      return 'Please enter a valid URL';
    }

    return null;
  }

  /// Number validation
  static String? validateNumber(String? value, {
    String fieldName = 'Number',
    double? min,
    double? max,
    bool allowDecimals = true,
    int? decimalPlaces,
    bool allowNegative = true,
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    final number = double.tryParse(value);
    if (number == null) {
      return 'Please enter a valid number';
    }

    if (!allowNegative && number < 0) {
      return '$fieldName cannot be negative';
    }

    if (min != null && number < min) {
      return '$fieldName must be at least $min';
    }

    if (max != null && number > max) {
      return '$fieldName must be at most $max';
    }

    if (!allowDecimals && !number.isInteger) {
      return '$fieldName must be an integer';
    }

    if (decimalPlaces != null) {
      final decimalPart = value.split('.');
      if (decimalPart.length > 1 && decimalPart[1].length > decimalPlaces) {
        return '$fieldName can have at most $decimalPlaces decimal places';
      }
    }

    return null;
  }

  /// Age validation
  static String? validateAge(String? value, {
    int minAge = 0,
    int maxAge = 150,
    String fieldName = 'Age',
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    final age = int.tryParse(value);
    if (age == null) {
      return 'Please enter a valid $fieldName';
    }

    if (age < minAge) {
      return '$fieldName must be at least $minAge';
    }

    if (age > maxAge) {
      return '$fieldName must be less than $maxAge';
    }

    return null;
  }

  /// Date validation
  static String? validateDate(String? value, {
    DateTime? minDate,
    DateTime? maxDate,
    String fieldName = 'Date',
    String format = 'dd/MM/yyyy',
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }

    try {
      // Basic date parsing (you might want to use a proper date parsing library)
      final parts = value.split('/');
      if (parts.length != 3) {
        return 'Please enter a valid date in $format format';
      }

      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      final date = DateTime(year, month, day);

      if (date.day != day || date.month != month || date.year != year) {
        return 'Please enter a valid date';
      }

      if (minDate != null && date.isBefore(minDate)) {
        return '$fieldName cannot be before ${minDate.toString().split(' ')[0]}';
      }

      if (maxDate != null && date.isAfter(maxDate)) {
        return '$fieldName cannot be after ${maxDate.toString().split(' ')[0]}';
      }

    } catch (e) {
      return 'Please enter a valid date in $format format';
    }

    return null;
  }

  /// Credit card validation
  static String? validateCreditCard(String? value) {
    if (value == null || value.isEmpty) {
      return 'Credit card number is required';
    }

    // Remove spaces and dashes
    final cleanCard = value.replaceAll(RegExp(r'[\s-]'), '');

    if (cleanCard.length < 13 || cleanCard.length > 19) {
      return 'Credit card number must be between 13 and 19 digits';
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(cleanCard)) {
      return 'Credit card number must contain only digits';
    }

    // Luhn algorithm check
    int sum = 0;
    bool isEven = false;

    for (int i = cleanCard.length - 1; i >= 0; i--) {
      int digit = int.parse(cleanCard[i]);

      if (isEven) {
        digit *= 2;
        if (digit > 9) {
          digit -= 9;
        }
      }

      sum += digit;
      isEven = !isEven;
    }

    if (sum % 10 != 0) {
      return 'Please enter a valid credit card number';
    }

    return null;
  }

  /// CVV validation
  static String? validateCVV(String? value) {
    if (value == null || value.isEmpty) {
      return 'CVV is required';
    }

    if (!RegExp(r'^[0-9]{3,4}$').hasMatch(value)) {
      return 'CVV must be 3 or 4 digits';
    }

    return null;
  }

  /// Expiration date validation
  static String? validateExpirationDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Expiration date is required';
    }

    try {
      final parts = value.split('/');
      if (parts.length != 2) {
        return 'Please enter a valid expiration date (MM/YY)';
      }

      final month = int.parse(parts[0]);
      final year = 2000 + int.parse(parts[1]); // Assuming 20xx

      if (month < 1 || month > 12) {
        return 'Please enter a valid month';
      }

      final now = DateTime.now();
      final expirationDate = DateTime(year, month);
      
      if (expirationDate.isBefore(DateTime(now.year, now.month))) {
        return 'Card has expired';
      }

    } catch (e) {
      return 'Please enter a valid expiration date (MM/YY)';
    }

    return null;
  }

  /// Required field validation
  static String? validateRequired(String? value, {String fieldName = 'Field'}) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  /// Length validation
  static String? validateLength(String? value, {
    String fieldName = 'Field',
    int? minLength,
    int? maxLength,
  }) {
    if (value == null) return null;

    if (minLength != null && value.length < minLength) {
      return '$fieldName must be at least $minLength characters long';
    }

    if (maxLength != null && value.length > maxLength) {
      return '$fieldName must be less than $maxLength characters long';
    }

    return null;
  }

  /// Regex validation
  static String? validateRegex(String? value, {
    String fieldName = 'Field',
    required String pattern,
    String? errorMessage,
  }) {
    if (value == null) return null;

    if (!RegExp(pattern).hasMatch(value)) {
      return errorMessage ?? '$fieldName is invalid';
    }

    return null;
  }

  /// Select field validation
  static String? validateSelect(dynamic value, {
    String fieldName = 'Field',
    List<dynamic>? allowedValues,
  }) {
    if (value == null) {
      return 'Please select a $fieldName';
    }

    if (allowedValues != null && !allowedValues.contains(value)) {
      return 'Selected $fieldName is not valid';
    }

    return null;
  }

  /// Checkbox validation
  static String? validateCheckbox(bool? value, {
    String fieldName = 'Field',
    bool mustBeChecked = true,
  }) {
    if (mustBeChecked && value != true) {
      return 'You must agree to the $fieldName';
    }

    return null;
  }

  /// File validation
  static String? validateFile(dynamic value, {
    String fieldName = 'File',
    List<String>? allowedExtensions,
    int? maxSizeBytes,
    int? minSizeBytes,
  }) {
    if (value == null) {
      return 'Please select a $fieldName';
    }

    // This would need to be implemented based on your file handling
    // For now, it's a placeholder

    return null;
  }

  /// Custom validation
  static String? validateCustom(String? value, {
    String fieldName = 'Field',
    required String? Function(String? value) validator,
  }) {
    return validator(value);
  }

  /// Multiple validators
  static String? validateMultiple(String? value, List<String? Function(String?)> validators) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) {
        return result;
      }
    }
    return null;
  }

  /// Password strength validation
  static PasswordStrength validatePasswordStrength(String password) {
    int score = 0;

    if (password.length >= 8) score++;
    if (password.length >= 12) score++;
    if (password.contains(RegExp(r'[A-Z]'))) score++;
    if (password.contains(RegExp(r'[a-z]'))) score++;
    if (password.contains(RegExp(r'[0-9]'))) score++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score++;
    if (password.length >= 16) score++;
    if (password.contains(RegExp(r'[^a-zA-Z0-9!@#$%^&*(),.?":{}|<>]'))) score++;

    if (score <= 2) return PasswordStrength.weak;
    if (score <= 4) return PasswordStrength.fair;
    if (score <= 6) return PasswordStrength.good;
    return PasswordStrength.strong;
  }

  /// Get password strength message
  static String getPasswordStrengthMessage(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return 'Weak password';
      case PasswordStrength.fair:
        return 'Fair password';
      case PasswordStrength.good:
        return 'Good password';
      case PasswordStrength.strong:
        return 'Strong password';
    }
  }

  /// Get password strength color
  static Color getPasswordStrengthColor(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return Colors.red;
      case PasswordStrength.fair:
        return Colors.orange;
      case PasswordStrength.good:
        return Colors.yellow;
      case PasswordStrength.strong:
        return Colors.green;
    }
  }

  /// Validate form field
  static String? validateFormField(
    String? value,
    List<ValidationRule> rules,
  ) {
    for (final rule in rules) {
      if (rule.enabled) {
        final result = rule.validator(value);
        if (result != null) {
          return result;
        }
      }
    }
    return null;
  }

  /// Create common validation rules
  static List<ValidationRule> createCommonRules({
    bool required = false,
    int? minLength,
    int? maxLength,
    String? regexPattern,
    String? customValidator,
  }) {
    final rules = <ValidationRule>[];

    if (required) {
      rules.add(ValidationRule(
        validator: validateRequired,
        enabled: true,
      ));
    }

    if (minLength != null || maxLength != null) {
      rules.add(ValidationRule(
        validator: (value) => validateLength(
          value,
          minLength: minLength,
          maxLength: maxLength,
        ),
        enabled: true,
      ));
    }

    if (regexPattern != null) {
      rules.add(ValidationRule(
        validator: (value) => validateRegex(
          value,
          pattern: regexPattern,
        ),
        enabled: true,
      ));
    }

    return rules;
  }
}

/// Password strength enum
enum PasswordStrength {
  weak,
  fair,
  good,
  strong,
}

/// Validation rule class
class ValidationRule {
  final String? Function(String?) validator;
  bool enabled;

  ValidationRule({
    required this.validator,
    this.enabled = true,
  });
}

/// Form field validator class
class FormFieldValidator {
  final List<ValidationRule> rules;

  FormFieldValidator(this.rules);

  String? validate(String? value) {
    return Validators.validateFormField(value, rules);
  }

  void enableRule(int index) {
    if (index >= 0 && index < rules.length) {
      rules[index].enabled = true;
    }
  }

  void disableRule(int index) {
    if (index >= 0 && index < rules.length) {
      rules[index].enabled = false;
    }
  }

  void enableAllRules() {
    for (final rule in rules) {
      rule.enabled = true;
    }
  }

  void disableAllRules() {
    for (final rule in rules) {
      rule.enabled = false;
    }
  }

  void addRule(ValidationRule rule) {
    rules.add(rule);
  }

  void removeRule(int index) {
    if (index >= 0 && index < rules.length) {
      rules.removeAt(index);
    }
  }

  void clearRules() {
    rules.clear();
  }
}

/// Pre-built validators
class PrebuiltValidators {
  static FormFieldValidator emailValidator() {
    return FormFieldValidator([
      ValidationRule(validator: Validators.validateEmail),
    ]);
  }

  static FormFieldValidator passwordValidator({
    int minLength = 8,
    int maxLength = 128,
    bool requireUppercase = true,
    bool requireLowercase = true,
    bool requireNumbers = true,
    bool requireSpecialChars = true,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validatePassword(
          value,
          minLength: minLength,
          maxLength: maxLength,
          requireUppercase: requireUppercase,
          requireLowercase: requireLowercase,
          requireNumbers: requireNumbers,
          requireSpecialChars: requireSpecialChars,
        ),
      ),
    ]);
  }

  static FormFieldValidator usernameValidator({
    int minLength = 3,
    int maxLength = 30,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateUsername(
          value,
          minLength: minLength,
          maxLength: maxLength,
        ),
      ),
    ]);
  }

  static FormFieldValidator phoneValidator({
    int minLength = 10,
    int maxLength = 15,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validatePhone(
          value,
          minLength: minLength,
          maxLength: maxLength,
        ),
      ),
    ]);
  }

  static FormFieldValidator nameValidator({
    String fieldName = 'Name',
    int minLength = 2,
    int maxLength = 50,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateName(
          value,
          fieldName: fieldName,
          minLength: minLength,
          maxLength: maxLength,
        ),
      ),
    ]);
  }

  static FormFieldValidator urlValidator({
    bool requireHttps = false,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateUrl(
          value,
          requireHttps: requireHttps,
        ),
      ),
    ]);
  }

  static FormFieldValidator numberValidator({
    String fieldName = 'Number',
    double? min,
    double? max,
    bool allowDecimals = true,
    bool allowNegative = true,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateNumber(
          value,
          fieldName: fieldName,
          min: min,
          max: max,
          allowDecimals: allowDecimals,
          allowNegative: allowNegative,
        ),
      ),
    ]);
  }

  static FormFieldValidator ageValidator({
    int minAge = 0,
    int maxAge = 150,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateAge(
          value,
          minAge: minAge,
          maxAge: maxAge,
        ),
      ),
    ]);
  }

  static FormFieldValidator dateValidator({
    DateTime? minDate,
    DateTime? maxDate,
    String format = 'dd/MM/yyyy',
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateDate(
          value,
          minDate: minDate,
          maxDate: maxDate,
          format: format,
        ),
      ),
    ]);
  }

  static FormFieldValidator creditCardValidator() {
    return FormFieldValidator([
      ValidationRule(validator: Validators.validateCreditCard),
    ]);
  }

  static FormFieldValidator cvvValidator() {
    return FormFieldValidator([
      ValidationRule(validator: Validators.validateCVV),
    ]);
  }

  static FormFieldValidator expirationDateValidator() {
    return FormFieldValidator([
      ValidationRule(validator: Validators.validateExpirationDate),
    ]);
  }

  static FormFieldValidator requiredValidator({
    String fieldName = 'Field',
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateRequired(
          value,
          fieldName: fieldName,
        ),
      ),
    ]);
  }

  static FormFieldValidator lengthValidator({
    String fieldName = 'Field',
    int? minLength,
    int? maxLength,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateLength(
          value,
          fieldName: fieldName,
          minLength: minLength,
          maxLength: maxLength,
        ),
      ),
    ]);
  }

  static FormFieldValidator regexValidator({
    String fieldName = 'Field',
    required String pattern,
    String? errorMessage,
  }) {
    return FormFieldValidator([
      ValidationRule(
        validator: (value) => Validators.validateRegex(
          value,
          fieldName: fieldName,
          pattern: pattern,
          errorMessage: errorMessage,
        ),
      ),
    ]);
  }
}
