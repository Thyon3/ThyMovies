import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Advanced form validation system
/// 
/// This provides comprehensive form validation with:
/// - Built-in validators
/// - Custom validation rules
/// - Real-time validation
/// - Error message customization
/// - Conditional validation
/// - Async validation support

/// Validation result
class ValidationResult {
  final bool isValid;
  final String? errorMessage;
  final String? errorType;
  final dynamic errorData;

  const ValidationResult({
    required this.isValid,
    this.errorMessage,
    this.errorType,
    this.errorData,
  });

  factory ValidationResult.success() {
    return const ValidationResult(isValid: true);
  }

  factory ValidationResult.error(String message, {String? errorType, dynamic errorData}) {
    return ValidationResult(
      isValid: false,
      errorMessage: message,
      errorType: errorType,
      errorData: errorData,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ValidationResult &&
          runtimeType == other.runtimeType &&
          isValid == other.isValid &&
          errorMessage == other.errorMessage &&
          errorType == other.errorType;

  @override
  int get hashCode =>
      isValid.hashCode ^
      errorMessage.hashCode ^
      errorType.hashCode;
}

/// Validation rule interface
abstract class ValidationRule<T> {
  const ValidationRule();
  ValidationResult validate(T value);
  String get errorMessage;
}

/// Required field validator
class RequiredValidator extends ValidationRule<String> {
  final String? customMessage;
  final bool allowWhitespace;

  const RequiredValidator({
    this.customMessage,
    this.allowWhitespace = false,
  });

  @override
  ValidationResult validate(String value) {
    if (value.isEmpty) {
      return ValidationResult.error(
        customMessage ?? 'This field is required',
        errorType: 'required',
      );
    }

    if (!allowWhitespace && value.trim().isEmpty) {
      return ValidationResult.error(
        customMessage ?? 'This field cannot be empty',
        errorType: 'required',
      );
    }

    return ValidationResult.success();
  }

  @override
  String get errorMessage => customMessage ?? 'This field is required';
}

/// Email validator
class EmailValidator extends ValidationRule<String> {
  final String? customMessage;
  final bool allowEmpty;

  const EmailValidator({
    this.customMessage,
    this.allowEmpty = false,
  });

  @override
  ValidationResult validate(String value) {
    if (allowEmpty && value.isEmpty) {
      return ValidationResult.success();
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return ValidationResult.error(
        customMessage ?? 'Please enter a valid email address',
        errorType: 'email',
      );
    }

    return ValidationResult.success();
  }

  @override
  String get errorMessage => customMessage ?? 'Please enter a valid email address';
}

/// Password validator
class PasswordValidator extends ValidationRule<String> {
  final String? customMessage;
  final int minLength;
  final bool requireUppercase;
  final bool requireLowercase;
  final bool requireNumbers;
  final bool requireSpecialChars;
  final String? customPattern;

  const PasswordValidator({
    this.customMessage,
    this.minLength = 8,
    this.requireUppercase = true,
    this.requireLowercase = true,
    this.requireNumbers = true,
    this.requireSpecialChars = true,
    this.customPattern,
  });

  @override
  ValidationResult validate(String value) {
    if (value.length < minLength) {
      return ValidationResult.error(
        customMessage ?? 'Password must be at least $minLength characters',
        errorType: 'password_length',
        errorData: {'required_length': minLength},
      );
    }

    if (requireUppercase && !value.contains(RegExp(r'[A-Z]'))) {
      return ValidationResult.error(
        customMessage ?? 'Password must contain at least one uppercase letter',
        errorType: 'password_uppercase',
      );
    }

    if (requireLowercase && !value.contains(RegExp(r'[a-z]'))) {
      return ValidationResult.error(
        customMessage ?? 'Password must contain at least one lowercase letter',
        errorType: 'password_lowercase',
      );
    }

    if (requireNumbers && !value.contains(RegExp(r'[0-9]'))) {
      return ValidationResult.error(
        customMessage ?? 'Password must contain at least one number',
        errorType: 'password_numbers',
      );
    }

    if (requireSpecialChars && !value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return ValidationResult.error(
        customMessage ?? 'Password must contain at least one special character',
        errorType: 'password_special',
      );
    }

    if (customPattern != null && !value.contains(RegExp(customPattern!))) {
      return ValidationResult.error(
        customMessage ?? 'Password does not meet the required pattern',
        errorType: 'password_pattern',
      );
    }

    return ValidationResult.success();
  }

  @override
  String get errorMessage => customMessage ?? 'Password requirements not met';
}

/// Phone number validator
class PhoneValidator extends ValidationRule<String> {
  final String? customMessage;
  final String? countryCode;
  final bool allowEmpty;

  const PhoneValidator({
    this.customMessage,
    this.countryCode,
    this.allowEmpty = false,
  });

  @override
  ValidationResult validate(String value) {
    if (allowEmpty && value.isEmpty) {
      return ValidationResult.success();
    }

    // Remove all non-digit characters
    final cleanPhone = value.replaceAll(RegExp(r'[^\d]'), '');

    String pattern;
    if (countryCode != null) {
      switch (countryCode) {
        case 'US':
          pattern = r'^\d{10}$';
          break;
        case 'UK':
          pattern = r'^\d{10,11}$';
          break;
        default:
          pattern = r'^\d{8,15}$';
      }
    } else {
      pattern = r'^\d{8,15}$';
    }

    final phoneRegex = RegExp(pattern);

    if (!phoneRegex.hasMatch(cleanPhone)) {
      return ValidationResult.error(
        customMessage ?? 'Please enter a valid phone number',
        errorType: 'phone',
        errorData: {'country_code': countryCode},
      );
    }

    return ValidationResult.success();
  }

  @override
  String get errorMessage => customMessage ?? 'Please enter a valid phone number';
}

/// Number range validator
class NumberRangeValidator extends ValidationRule<num> {
  final String? customMessage;
  final num? min;
  final num? max;
  final bool allowEmpty;

  const NumberRangeValidator({
    this.customMessage,
    this.min,
    this.max,
    this.allowEmpty = false,
  });

  @override
  ValidationResult validate(num value) {
    if (allowEmpty && value == 0) {
      return ValidationResult.success();
    }

    if (min != null && value < min!) {
      return ValidationResult.error(
        customMessage ?? 'Value must be at least $min',
        errorType: 'min_value',
        errorData: {'min_value': min},
      );
    }

    if (max != null && value > max!) {
      return ValidationResult.error(
        customMessage ?? 'Value must be at most $max',
        errorType: 'max_value',
        errorData: {'max_value': max},
      );
    }

    return ValidationResult.success();
  }

  @override
  String get errorMessage => customMessage ?? 'Value out of range';
}

/// Length validator
class LengthValidator extends ValidationRule<String> {
  final String? customMessage;
  final int? minLength;
  final int? maxLength;
  final bool allowEmpty;

  const LengthValidator({
    this.customMessage,
    this.minLength,
    this.maxLength,
    this.allowEmpty = false,
  });

  @override
  ValidationResult validate(String value) {
    if (allowEmpty && value.isEmpty) {
      return ValidationResult.success();
    }

    if (minLength != null && value.length < minLength!) {
      return ValidationResult.error(
        customMessage ?? 'Must be at least $minLength characters',
        errorType: 'min_length',
        errorData: {'min_length': minLength},
      );
    }

    if (maxLength != null && value.length > maxLength!) {
      return ValidationResult.error(
        customMessage ?? 'Must be at most $maxLength characters',
        errorType: 'max_length',
        errorData: {'max_length': maxLength},
      );
    }

    return ValidationResult.success();
  }

  @override
  String get errorMessage => customMessage ?? 'Invalid length';
}

/// Pattern validator
class PatternValidator extends ValidationRule<String> {
  final String? customMessage;
  final RegExp pattern;
  final String? errorType;
  final bool allowEmpty;

  const PatternValidator({
    this.customMessage,
    required this.pattern,
    this.errorType,
    this.allowEmpty = false,
  });

  @override
  ValidationResult validate(String value) {
    if (allowEmpty && value.isEmpty) {
      return ValidationResult.success();
    }

    if (!pattern.hasMatch(value)) {
      return ValidationResult.error(
        customMessage ?? 'Invalid format',
        errorType: errorType ?? 'pattern',
      );
    }

    return ValidationResult.success();
  }

  @override
  String get errorMessage => customMessage ?? 'Invalid format';
}

/// Custom validator
class CustomValidator extends ValidationRule<T> {
  final String? customMessage;
  final bool Function(T value) validator;
  final String? errorType;

  const CustomValidator({
    this.customMessage,
    required this.validator,
    this.errorType,
  });

  @override
  ValidationResult validate(T value) {
    if (validator(value)) {
      return ValidationResult.success();
    }

    return ValidationResult.error(
      customMessage ?? 'Invalid value',
      errorType: errorType ?? 'custom',
    );
  }

  @override
  String get errorMessage => customMessage ?? 'Invalid value';
}

/// Async validator
class AsyncValidator<T> extends ValidationRule<T> {
  final String? customMessage;
  final Future<bool> Function(T value) validator;
  final String? errorType;
  final bool allowEmpty;

  const AsyncValidator({
    this.customMessage,
    required this.validator,
    this.errorType,
    this.allowEmpty = false,
  });

  @override
  ValidationResult validate(T value) {
    // Async validation cannot be performed synchronously
    // Return success and let the form handle async validation
    return ValidationResult.success();
  }

  @override
  String get errorMessage => customMessage ?? 'Validation in progress';

  /// Perform async validation
  Future<ValidationResult> validateAsync(T value) async {
    if (allowEmpty && value == null) {
      return ValidationResult.success();
    }

    try {
      final isValid = await validator(value);
      if (isValid) {
        return ValidationResult.success();
      }

      return ValidationResult.error(
        customMessage ?? 'Invalid value',
        errorType: errorType ?? 'async',
      );
    } catch (e) {
      return ValidationResult.error(
        'Validation failed: $e',
        errorType: 'async_error',
      );
    }
  }
}

/// Form field configuration
class FormFieldConfig {
  final String key;
  dynamic initialValue;
  final List<ValidationRule> validators;
  final bool enabled;
  final bool required;
  final String? label;
  final String? hint;
  final TextInputType keyboardType;
  final bool obscureText;
  final int? maxLines;
  final int? maxLength;
  final Map<String, dynamic>? customProperties;

  FormFieldConfig({
    required this.key,
    this.initialValue,
    this.validators = const [],
    this.enabled = true,
    this.required = false,
    this.label,
    this.hint,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLength,
    this.customProperties,
  });
}

/// Form validation result
class FormValidationResult {
  final bool isValid;
  final Map<String, ValidationResult> fieldResults;
  final List<String> globalErrors;

  const FormValidationResult({
    required this.isValid,
    required this.fieldResults,
    this.globalErrors = const [],
  });

  factory FormValidationResult.success() {
    return const FormValidationResult(
      isValid: true,
      fieldResults: {},
    );
  }

  factory FormValidationResult.error(
    Map<String, ValidationResult> fieldResults,
    List<String> globalErrors,
  ) {
    return FormValidationResult(
      isValid: false,
      fieldResults: fieldResults,
      globalErrors: globalErrors,
    );
  }

  /// Get all error messages
  List<String> get allErrors {
    final errors = <String>[];
    
    // Add field errors
    for (final result in fieldResults.values) {
      if (!result.isValid && result.errorMessage != null) {
        errors.add(result.errorMessage!);
      }
    }
    
    // Add global errors
    errors.addAll(globalErrors);
    
    return errors;
  }

  /// Get errors for a specific field
  String? getFieldError(String fieldKey) {
    final result = fieldResults[fieldKey];
    return result?.errorMessage;
  }

  /// Check if a specific field is valid
  bool isFieldValid(String fieldKey) {
    final result = fieldResults[fieldKey];
    return result?.isValid ?? true;
  }
}

/// Advanced form validator
class AdvancedFormValidator {
  final Map<String, FormFieldConfig> _fields = {};
  final Map<String, dynamic> _values = {};
  final Map<String, ValidationResult> _validationResults = {};
  final List<String> _globalErrors = [];

  /// Add a field to the form
  void addField(FormFieldConfig config) {
    _fields[config.key] = config;
    _values[config.key] = config.initialValue;
    
    // Add required validator if needed
    if (config.required && !config.validators.any((v) => v is RequiredValidator)) {
      config.validators.add(const RequiredValidator());
    }
  }

  /// Remove a field from the form
  void removeField(String key) {
    _fields.remove(key);
    _values.remove(key);
    _validationResults.remove(key);
  }

  /// Update field value
  void updateValue(String key, dynamic value) {
    _values[key] = value;
    _validateField(key);
  }

  /// Get field value
  dynamic getValue(String key) {
    return _values[key];
  }

  /// Get all field values
  Map<String, dynamic> getAllValues() {
    return Map.from(_values);
  }

  /// Validate a single field
  ValidationResult _validateField(String key) {
    final config = _fields[key];
    if (config == null || !config.enabled) {
      return ValidationResult.success();
    }

    final value = _values[key] ?? '';
    ValidationResult result = ValidationResult.success();

    for (final validator in config.validators) {
      result = validator.validate(value);
      if (!result.isValid) {
        break;
      }
    }

    _validationResults[key] = result;
    return result;
  }

  /// Validate all fields
  FormValidationResult validateAll() {
    final fieldResults = <String, ValidationResult>{};
    bool isValid = true;

    for (final key in _fields.keys) {
      final result = _validateField(key);
      fieldResults[key] = result;
      if (!result.isValid) {
        isValid = false;
      }
    }

    return FormValidationResult(
      isValid: isValid && _globalErrors.isEmpty,
      fieldResults: fieldResults,
      globalErrors: _globalErrors,
    );
  }

  /// Validate field asynchronously
  Future<ValidationResult> validateFieldAsync(String key) async {
    final config = _fields[key];
    if (config == null || !config.enabled) {
      return ValidationResult.success();
    }

    final value = _values[key] ?? '';
    ValidationResult result = ValidationResult.success();

    for (final validator in config.validators) {
      if (validator is AsyncValidator) {
        result = await validator.validateAsync(value);
      } else {
        result = validator.validate(value);
      }
      
      if (!result.isValid) {
        break;
      }
    }

    _validationResults[key] = result;
    return result;
  }

  /// Validate all fields asynchronously
  Future<FormValidationResult> validateAllAsync() async {
    final fieldResults = <String, ValidationResult>{};
    bool isValid = true;

    for (final key in _fields.keys) {
      final result = await validateFieldAsync(key);
      fieldResults[key] = result;
      if (!result.isValid) {
        isValid = false;
      }
    }

    return FormValidationResult(
      isValid: isValid && _globalErrors.isEmpty,
      fieldResults: fieldResults,
      globalErrors: _globalErrors,
    );
  }

  /// Add global error
  void addGlobalError(String error) {
    _globalErrors.add(error);
  }

  /// Clear global errors
  void clearGlobalErrors() {
    _globalErrors.clear();
  }

  /// Reset form
  void reset() {
    for (final key in _fields.keys) {
      _values[key] = _fields[key]!.initialValue;
      _validationResults.remove(key);
    }
    _globalErrors.clear();
  }

  /// Get field configuration
  FormFieldConfig? getFieldConfig(String key) {
    return _fields[key];
  }

  /// Get validation result for a field
  ValidationResult? getValidationResult(String key) {
    return _validationResults[key];
  }

  /// Check if form is valid
  bool get isValid {
    for (final result in _validationResults.values) {
      if (!result.isValid) {
        return false;
      }
    }
    return _globalErrors.isEmpty;
  }

  /// Get all validation results
  Map<String, ValidationResult> get allValidationResults {
    return Map.from(_validationResults);
  }
}

/// Form validation widget
class ValidatedForm extends ConsumerStatefulWidget {
  final AdvancedFormValidator validator;
  final Widget Function(BuildContext context, AdvancedFormValidator validator) builder;
  final bool autoValidate;
  final VoidCallback? onSubmit;
  final VoidCallback? onValid;
  final VoidCallback? onInvalid;

  const ValidatedForm({
    super.key,
    required this.validator,
    required this.builder,
    this.autoValidate = false,
    this.onSubmit,
    this.onValid,
    this.onInvalid,
  });

  @override
  ConsumerState<ValidatedForm> createState() => _ValidatedFormState();
}

class _ValidatedFormState extends ConsumerState<ValidatedForm> {
  bool _isValid = false;
  FormValidationResult? _validationResult;

  @override
  void initState() {
    super.initState();
    if (widget.autoValidate) {
      _validateForm();
    }
  }

  void _validateForm() {
    final result = widget.validator.validateAll();
    setState(() {
      _isValid = result.isValid;
      _validationResult = result;
    });

    if (result.isValid) {
      widget.onValid?.call();
    } else {
      widget.onInvalid?.call();
    }
  }

  Future<void> _validateFormAsync() async {
    final result = await widget.validator.validateAllAsync();
    setState(() {
      _isValid = result.isValid;
      _validationResult = result;
    });

    if (result.isValid) {
      widget.onValid?.call();
    } else {
      widget.onInvalid?.call();
    }
  }

  void _handleSubmit() {
    if (_isValid) {
      widget.onSubmit?.call();
    } else {
      _validateForm();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          widget.builder(context, widget.validator),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _isValid ? _handleSubmit : null,
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}

/// Validated text field widget
class ValidatedTextField extends ConsumerWidget {
  final String fieldKey;
  final AdvancedFormValidator validator;
  final String? label;
  final String? hint;
  final TextInputType keyboardType;
  final bool obscureText;
  final int? maxLines;
  final int? maxLength;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;

  const ValidatedTextField({
    super.key,
    required this.fieldKey,
    required this.validator,
    this.label,
    this.hint,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLength,
    this.enabled = true,
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = validator.getFieldConfig(fieldKey);
    final validationResult = validator.getValidationResult(fieldKey);
    final currentValue = validator.getValue(fieldKey) as String? ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          controller: TextEditingController(text: currentValue),
          keyboardType: keyboardType,
          obscureText: obscureText,
          maxLines: maxLines,
          maxLength: maxLength,
          enabled: enabled,
          onChanged: (value) {
            validator.updateValue(fieldKey, value);
            onChanged?.call(value);
          },
          onTap: onTap,
          decoration: InputDecoration(
            hintText: hint,
            errorText: validationResult?.errorMessage,
            border: const OutlineInputBorder(),
            enabledBorder: const OutlineInputBorder(),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
            errorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }
}
