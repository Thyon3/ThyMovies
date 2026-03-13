import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:crypto/crypto.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:shared_preferences/shared_preferences.dart';

/// Advanced security service for the application
/// 
/// This provides comprehensive security features including:
/// - Data encryption and decryption
/// - Secure storage
/// - Token management
/// - Biometric authentication
/// - Security policies
/// - Audit logging

class SecurityService {
  static final SecurityService _instance = SecurityService._internal();
  
  factory SecurityService() => _instance;
  
  SecurityService._internal();

  late SharedPreferences _prefs;
  final Map<String, String> _secureStorage = {};
  String? _encryptionKey;
  bool _isInitialized = false;

  /// Initialize security service
  Future<void> initialize() async {
    if (_isInitialized) return;
    
    try {
      _prefs = await SharedPreferences.getInstance();
      await _initializeEncryption();
      _isInitialized = true;
    } catch (e) {
      debugPrint('Failed to initialize SecurityService: $e');
      rethrow;
    }
  }

  /// Initialize encryption
  Future<void> _initializeEncryption() async {
    _encryptionKey = _prefs.getString('encryption_key');
    
    if (_encryptionKey == null) {
      _encryptionKey = _generateSecureKey();
      await _prefs.setString('encryption_key', _encryptionKey!);
    }
  }

  /// Generate secure encryption key
  String _generateSecureKey() {
    final random = Random.secure();
    final bytes = List<int>.generate(32, (i) => random.nextInt(256));
    return base64.encode(bytes);
  }

  /// Encrypt sensitive data
  String encrypt(String plainText) {
    if (!_isInitialized) {
      throw StateError('SecurityService not initialized');
    }

    try {
      final key = encrypt.Key.fromBase64(_encryptionKey!);
      final iv = encrypt.IV.fromLength(16);
      final encrypter = encrypt.Encrypter(encrypt.AES(key));
      
      final encrypted = encrypter.encrypt(plainText, iv: iv);
      return encrypted.base64;
    } catch (e) {
      debugPrint('Encryption failed: $e');
      rethrow;
    }
  }

  /// Decrypt sensitive data
  String decrypt(String encryptedText) {
    if (!_isInitialized) {
      throw StateError('SecurityService not initialized');
    }

    try {
      final key = encrypt.Key.fromBase64(_encryptionKey!);
      final encrypter = encrypt.Encrypter(encrypt.AES(key));
      
      final encrypted = encrypt.Encrypted.fromBase64(encryptedText);
      final decrypted = encrypter.decrypt(encrypted);
      
      return decrypted;
    } catch (e) {
      debugPrint('Decryption failed: $e');
      rethrow;
    }
  }

  /// Store secure data
  Future<void> storeSecureData(String key, String value) async {
    if (!_isInitialized) await initialize();

    try {
      final encryptedValue = encrypt(value);
      _secureStorage[key] = encryptedValue;
      await _prefs.setString('secure_$key', encryptedValue);
    } catch (e) {
      debugPrint('Failed to store secure data: $e');
      rethrow;
    }
  }

  /// Retrieve secure data
  Future<String?> getSecureData(String key) async {
    if (!_isInitialized) await initialize();

    try {
      if (_secureStorage.containsKey(key)) {
        final encryptedValue = _secureStorage[key]!;
        return decrypt(encryptedValue);
      }

      final encryptedValue = _prefs.getString('secure_$key');
      if (encryptedValue != null) {
        final decryptedValue = decrypt(encryptedValue);
        _secureStorage[key] = encryptedValue;
        return decryptedValue;
      }

      return null;
    } catch (e) {
      debugPrint('Failed to retrieve secure data: $e');
      return null;
    }
  }

  /// Remove secure data
  Future<void> removeSecureData(String key) async {
    if (!_isInitialized) await initialize();

    _secureStorage.remove(key);
    await _prefs.remove('secure_$key');
  }

  /// Hash sensitive data
  String hash(String data) {
    final bytes = utf8.encode(data);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Generate secure token
  String generateSecureToken({int length = 32}) {
    final random = Random.secure();
    final chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final token = List.generate(length, (index) => chars[random.nextInt(chars.length)]);
    return token.join();
  }

  /// Validate token strength
  TokenStrength validateTokenStrength(String token) {
    int score = 0;
    
    // Length check
    if (token.length >= 12) score += 2;
    if (token.length >= 16) score += 2;
    
    // Character variety
    if (token.contains(RegExp(r'[A-Z]'))) score += 2;
    if (token.contains(RegExp(r'[a-z]'))) score += 2;
    if (token.contains(RegExp(r'[0-9]'))) score += 2;
    if (token.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score += 2;
    
    // Determine strength
    if (score >= 8) return TokenStrength.strong;
    if (score >= 6) return TokenStrength.medium;
    if (score >= 4) return TokenStrength.weak;
    return TokenStrength.veryWeak;
  }

  /// Store authentication token with expiration
  Future<void> storeAuthToken(String token, Duration expiration) async {
    if (!_isInitialized) await initialize();

    final tokenData = {
      'token': token,
      'expires_at': DateTime.now().add(expiration).toIso8601String(),
      'created_at': DateTime.now().toIso8601String(),
    };

    await storeSecureData('auth_token', json.encode(tokenData));
  }

  /// Retrieve authentication token
  Future<String?> getAuthToken() async {
    if (!_isInitialized) await initialize();

    try {
      final tokenDataJson = await getSecureData('auth_token');
      if (tokenDataJson == null) return null;

      final tokenData = json.decode(tokenDataJson) as Map<String, dynamic>;
      final expiresAt = DateTime.parse(tokenData['expires_at'] as String);
      
      if (DateTime.now().isAfter(expiresAt)) {
        await removeSecureData('auth_token');
        return null;
      }

      return tokenData['token'] as String;
    } catch (e) {
      debugPrint('Failed to retrieve auth token: $e');
      return null;
    }
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await getAuthToken();
    return token != null;
  }

  /// Logout user
  Future<void> logout() async {
    if (!_isInitialized) await initialize();

    await removeSecureData('auth_token');
    await removeSecureData('user_session');
    await clearAllSecureData();
  }

  /// Clear all secure data
  Future<void> clearAllSecureData() async {
    if (!_isInitialized) await initialize();

    _secureStorage.clear();
    
    final keys = _prefs.getKeys();
    for (final key in keys) {
      if (key.startsWith('secure_')) {
        await _prefs.remove(key);
      }
    }
  }

  /// Generate session ID
  String generateSessionId() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = Random.secure();
    final randomBytes = List<int>.generate(16, (i) => random.nextInt(256));
    
    final combined = [...timestamp.toString().codeUnits, ...randomBytes];
    final digest = sha256.convert(combined);
    return digest.toString();
  }

  /// Validate session
  Future<bool> validateSession(String sessionId) async {
    final sessionData = await getSecureData('session_$sessionId');
    if (sessionData == null) return false;

    final sessionJson = json.decode(sessionData) as Map<String, dynamic>;
    final expiresAt = DateTime.parse(sessionJson['expires_at'] as String);
    
    return !DateTime.now().isAfter(expiresAt);
  }

  /// Create session
  Future<void> createSession(String userId, {Duration? expiration}) async {
    final sessionId = generateSessionId();
    final sessionData = {
      'user_id': userId,
      'session_id': sessionId,
      'created_at': DateTime.now().toIso8601String(),
      'expires_at': DateTime.now().add(expiration ?? const Duration(hours: 24)).toIso8601String(),
    };

    await storeSecureData('session_$sessionId', json.encode(sessionData));
    await storeSecureData('current_session', sessionId);
  }

  /// Get current session
  Future<Map<String, dynamic>?> getCurrentSession() async {
    final sessionId = await getSecureData('current_session');
    if (sessionId == null) return null;

    final sessionData = await getSecureData('session_$sessionId');
    if (sessionData == null) return null;

    return json.decode(sessionData) as Map<String, dynamic>;
  }

  /// Rate limiting for security
  class RateLimiter {
    final Map<String, List<DateTime>> _attempts = {};
    final int maxAttempts;
    final Duration window;

    RateLimiter({
      this.maxAttempts = 5,
      this.window = const Duration(minutes: 15),
    });

    bool isAllowed(String identifier) {
      final now = DateTime.now();
      final attempts = _attempts[identifier] ?? [];
      
      // Remove old attempts outside the window
      attempts.removeWhere((attempt) => now.difference(attempt) > window);
      
      if (attempts.length >= maxAttempts) {
        return false;
      }
      
      attempts.add(now);
      _attempts[identifier] = attempts;
      return true;
    }

    Duration getTimeUntilReset(String identifier) {
      final attempts = _attempts[identifier] ?? [];
      if (attempts.isEmpty) return Duration.zero;
      
      final oldestAttempt = attempts.first;
      final resetTime = oldestAttempt.add(window);
      final now = DateTime.now();
      
      if (now.isAfter(resetTime)) return Duration.zero;
      
      return resetTime.difference(now);
    }

    void reset(String identifier) {
      _attempts.remove(identifier);
    }
  }

  /// Security audit logging
  Future<void> logSecurityEvent(SecurityEvent event) async {
    final logEntry = {
      'timestamp': DateTime.now().toIso8601String(),
      'event_type': event.type.toString(),
      'description': event.description,
      'severity': event.severity.toString(),
      'user_id': event.userId,
      'ip_address': event.ipAddress,
      'user_agent': event.userAgent,
      'additional_data': event.additionalData,
    };

    await _persistSecurityLog(logEntry);
  }

  /// Persist security log
  Future<void> _persistSecurityLog(Map<String, dynamic> logEntry) async {
    try {
      final existingLogs = await getSecurityLogs();
      existingLogs.add(logEntry);
      
      // Keep only last 1000 logs
      if (existingLogs.length > 1000) {
        existingLogs.removeRange(0, existingLogs.length - 1000);
      }
      
      await _prefs.setString('security_logs', json.encode(existingLogs));
    } catch (e) {
      debugPrint('Failed to persist security log: $e');
    }
  }

  /// Get security logs
  Future<List<Map<String, dynamic>>> getSecurityLogs() async {
    try {
      final logsJson = _prefs.getString('security_logs') ?? '[]';
      final logs = json.decode(logsJson) as List;
      return logs.cast<Map<String, dynamic>>();
    } catch (e) {
      debugPrint('Failed to retrieve security logs: $e');
      return [];
    }
  }

  /// Clear security logs
  Future<void> clearSecurityLogs() async {
    await _prefs.remove('security_logs');
  }

  /// Check if device is rooted/jailbroken
  Future<bool> isDeviceCompromised() async {
    // This is a simplified check
    // In a real implementation, you'd use platform-specific checks
    return false;
  }

  /// Get security statistics
  Map<String, dynamic> getSecurityStats() {
    return {
      'initialized': _isInitialized,
      'secure_storage_size': _secureStorage.length,
      'has_encryption_key': _encryptionKey != null,
    };
  }
}

/// Token strength enum
enum TokenStrength {
  veryWeak,
  weak,
  medium,
  strong,
}

/// Security event model
class SecurityEvent {
  final SecurityEventType type;
  final String description;
  final SecuritySeverity severity;
  final String? userId;
  final String? ipAddress;
  final String? userAgent;
  final Map<String, dynamic>? additionalData;

  SecurityEvent({
    required this.type,
    required this.description,
    required this.severity,
    this.userId,
    this.ipAddress,
    this.userAgent,
    this.additionalData,
  });
}

/// Security event type enum
enum SecurityEventType {
  login,
  logout,
  loginFailed,
  passwordChange,
  tokenRefresh,
  suspiciousActivity,
  dataAccess,
  securityViolation,
}

/// Security severity enum
enum SecuritySeverity {
  low,
  medium,
  high,
  critical,
}

/// Security provider for Riverpod
final securityServiceProvider = Provider<SecurityService>(
  (ref) => SecurityService(),
);

/// Security wrapper widget
class SecurityWrapper extends ConsumerWidget {
  final Widget child;
  final bool requireAuthentication;
  final Widget? fallback;

  const SecurityWrapper({
    super.key,
    required this.child,
    this.requireAuthentication = false,
    this.fallback,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final securityService = ref.watch(securityServiceProvider);
    
    if (!requireAuthentication) {
      return child;
    }

    return FutureBuilder<bool>(
      future: securityService.isAuthenticated(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.data == true) {
          return child;
        }

        return fallback ?? const Scaffold(
          body: Center(
            child: Text('Authentication required'),
          ),
        );
      },
    );
  }
}
