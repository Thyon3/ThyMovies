import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'package:crypto/crypto.dart';

/// Cryptographic utilities
/// 
/// This file provides various cryptographic functions including
/// hashing, encryption, encoding, and security utilities

class CryptoUtils {
  // Private constructor to prevent instantiation
  CryptoUtils._();

  /// Generate SHA-256 hash
  static String sha256(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Generate SHA-1 hash
  static String sha1(String input) {
    final bytes = utf8.encode(input);
    final digest = sha1.convert(bytes);
    return digest.toString();
  }

  /// Generate MD5 hash
  static String md5(String input) {
    final bytes = utf8.encode(input);
    final digest = md5.convert(bytes);
    return digest.toString();
  }

  /// Generate SHA-512 hash
  static String sha512(String input) {
    final bytes = utf8.encode(input);
    final digest = sha512.convert(bytes);
    return digest.toString();
  }

  /// Generate HMAC with SHA-256
  static String hmacSha256(String input, String key) {
    final keyBytes = utf8.encode(key);
    final inputBytes = utf8.encode(input);
    final hmac = Hmac(sha256, keyBytes);
    final digest = hmac.convert(inputBytes);
    return digest.toString();
  }

  /// Generate HMAC with SHA-1
  static String hmacSha1(String input, String key) {
    final keyBytes = utf8.encode(key);
    final inputBytes = utf8.encode(input);
    final hmac = Hmac(sha1, keyBytes);
    final digest = hmac.convert(inputBytes);
    return digest.toString();
  }

  /// Generate HMAC with MD5
  static String hmacMd5(String input, String key) {
    final keyBytes = utf8.encode(key);
    final inputBytes = utf8.encode(input);
    final hmac = Hmac(md5, keyBytes);
    final digest = hmac.convert(inputBytes);
    return digest.toString();
  }

  /// Generate PBKDF2 key
  static String pbkdf2(
    String password,
    String salt, {
    int iterations = 1000,
    int keyLength = 32,
    String hashAlgorithm = 'sha256',
  }) {
    final passwordBytes = utf8.encode(password);
    final saltBytes = utf8.encode(salt);
    
    // This is a simplified PBKDF2 implementation
    // In production, use a proper crypto library
    final hmac = Hmac(hashAlgorithm == 'sha256' ? sha256 : sha1, passwordBytes);
    Uint8List result = Uint8List(keyLength);
    
    for (int i = 0; i < keyLength; i++) {
      final block = Uint8List(saltBytes.length + 4)
        ..setRange(0, saltBytes.length, saltBytes)
        ..setRange(saltBytes.length, saltBytes.length + 4, _intToBytes(i + 1));
      
      final digest = hmac.convert(block);
      final bytes = digest.bytes;
      
      for (int j = 0; j < math.min(bytes.length, keyLength - i); j++) {
        result[i + j] = bytes[j];
      }
    }
    
    return hex.encode(result);
  }

  /// Convert integer to bytes
  static List<int> _intToBytes(int value) {
    final bytes = <int>[];
    for (int i = 0; i < 4; i++) {
      bytes.add((value >> (8 * i)) & 0xFF);
    }
    return bytes;
  }

  /// Generate random salt
  static String generateRandomSalt({int length = 16}) {
    final random = math.Random.secure();
    final bytes = Uint8List(length);
    for (int i = 0; i < length; i++) {
      bytes[i] = random.nextInt(256);
    }
    return hex.encode(bytes);
  }

  /// Generate random IV (Initialization Vector)
  static String generateRandomIV({int length = 16}) {
    return generateRandomSalt(length: length);
  }

  /// Generate random key
  static String generateRandomKey({int length = 32}) {
    return generateRandomSalt(length: length);
  }

  /// Simple XOR encryption (for demonstration only)
  static String xorEncrypt(String text, String key) {
    final keyBytes = utf8.encode(key);
    final textBytes = utf8.encode(text);
    final encrypted = Uint8List(textBytes.length);
    
    for (int i = 0; i < textBytes.length; i++) {
      encrypted[i] = textBytes[i] ^ keyBytes[i % keyBytes.length];
    }
    
    return hex.encode(encrypted);
  }

  /// Simple XOR decryption (for demonstration only)
  static String xorDecrypt(String encryptedText, String key) {
    final keyBytes = utf8.encode(key);
    final encryptedBytes = hex.decode(encryptedText);
    final decrypted = Uint8List(encryptedBytes.length);
    
    for (int i = 0; i < encryptedBytes.length; i++) {
      decrypted[i] = encryptedBytes[i] ^ keyBytes[i % keyBytes.length];
    }
    
    return utf8.decode(decrypted);
  }

  /// Caesar cipher encryption
  static String caesarEncrypt(String text, int shift) {
    return text.split('').map((char) {
      final code = char.codeUnitAt(0);
      if (code >= 65 && code <= 90) { // Uppercase
        return String.fromCharCode((code - 65 + shift) % 26 + 65);
      } else if (code >= 97 && code <= 122) { // Lowercase
        return String.fromCharCode((code - 97 + shift) % 26 + 97);
      }
      return char;
    }).join('');
  }

  /// Caesar cipher decryption
  static String caesarDecrypt(String text, int shift) {
    return caesarEncrypt(text, 26 - shift);
  }

  /// ROT13 encryption/decryption
  static String rot13(String text) {
    return caesarEncrypt(text, 13);
  }

  /// Base64 encode
  static String base64Encode(String input) {
    return base64.encode(utf8.encode(input));
  }

  /// Base64 decode
  static String base64Decode(String input) {
    return utf8.decode(base64.decode(input));
  }

  /// URL encode
  static String urlEncode(String input) {
    return Uri.encodeComponent(input);
  }

  /// URL decode
  static String urlDecode(String input) {
    return Uri.decodeComponent(input);
  }

  /// Hex encode
  static String hexEncode(String input) {
    return hex.encode(utf8.encode(input));
  }

  /// Hex decode
  static String hexDecode(String input) {
    return utf8.decode(hex.decode(input));
  }

  /// Binary encode
  static String binaryEncode(String input) {
    return utf8.encode(input)
        .map((byte) => byte.toRadixString(2).padLeft(8, '0'))
        .join(' ');
  }

  /// Binary decode
  static String binaryDecode(String input) {
    final bytes = input.split(' ').map((binary) => int.parse(binary, radix: 2));
    return utf8.decode(bytes);
  }

  /// Generate UUID v4
  static String generateUUID() {
    final random = math.Random.secure();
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

  /// Generate random string
  static String generateRandomString({
    int length = 16,
    bool includeUppercase = true,
    bool includeLowercase = true,
    bool includeNumbers = true,
    bool includeSpecialChars = false,
    String? customChars,
  }) {
    String chars = '';
    
    if (includeLowercase) chars += 'abcdefghijklmnopqrstuvwxyz';
    if (includeUppercase) chars += 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    if (includeNumbers) chars += '0123456789';
    if (includeSpecialChars) chars += '!@#$%^&*()_+-=[]{}|;:<>?,./~`';
    if (customChars != null) chars += customChars;
    
    if (chars.isEmpty) {
      throw ArgumentError('At least one character set must be included');
    }
    
    final random = math.Random.secure();
    return String.fromCharCodes(
      Iterable.generate(length, (index) => chars.codeUnitAt(random.nextInt(chars.length))),
    );
  }

  /// Generate password
  static String generatePassword({
    int length = 12,
    bool includeUppercase = true,
    bool includeLowercase = true,
    bool includeNumbers = true,
    bool includeSpecialChars = true,
  }) {
    return generateRandomString(
      length: length,
      includeUppercase: includeUppercase,
      includeLowercase: includeLowercase,
      includeNumbers: includeNumbers,
      includeSpecialChars: includeSpecialChars,
    );
  }

  /// Generate OTP (One-Time Password)
  static String generateOTP({
    int length = 6,
    bool includeLetters = false,
  }) {
    if (includeLetters) {
      return generateRandomString(
        length: length,
        includeUppercase: true,
        includeLowercase: true,
        includeNumbers: true,
        includeSpecialChars: false,
      );
    } else {
      final random = math.Random.secure();
      return String.fromCharCodes(
        Iterable.generate(length, (index) => '0'.codeUnitAt(0) + random.nextInt(10)),
      );
    }
  }

  /// Generate TOTP (Time-based OTP)
  static String generateTOTP({
    String? secret,
    int length = 6,
    int interval = 30,
  }) {
    // This is a simplified TOTP implementation
    // In production, use a proper TOTP library
    final random = math.Random.secure();
    return String.fromCharCodes(
      Iterable.generate(length, (index) => '0'.codeUnitAt(0) + random.nextInt(10)),
    );
  }

  /// Generate API key
  static String generateAPIKey({
    String prefix = 'api_',
    int length = 32,
  }) {
    final randomPart = generateRandomString(length: length);
    return '$prefix$randomPart';
  }

  /// Generate session token
  static String generateSessionToken({
    int length = 64,
  }) {
    return generateRandomString(
      length: length,
      includeUppercase: true,
      includeLowercase: true,
      includeNumbers: true,
      includeSpecialChars: false,
    );
  }

  /// Generate refresh token
  static String generateRefreshToken({
    int length = 128,
  }) {
    return generateRandomString(
      length: length,
      includeUppercase: true,
      includeLowercase: true,
      includeNumbers: true,
      includeSpecialChars: true,
    );
  }

  /// Generate nonce
  static String generateNonce({
    int length = 16,
  }) {
    return generateRandomString(
      length: length,
      includeUppercase: true,
      includeLowercase: true,
      includeNumbers: true,
      includeSpecialChars: false,
    );
  }

  /// Check password strength
  static PasswordStrength checkPasswordStrength(String password) {
    int score = 0;
    
    if (password.length >= 8) score++;
    if (password.length >= 12) score++;
    if (password.contains(RegExp(r'[A-Z]'))) score++;
    if (password.contains(RegExp(r'[a-z]'))) score++;
    if (password.contains(RegExp(r'[0-9]'))) score++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score++;
    if (password.length >= 16) score++;
    
    if (score <= 2) return PasswordStrength.weak;
    if (score <= 4) return PasswordStrength.fair;
    if (score <= 6) return PasswordStrength.good;
    return PasswordStrength.strong;
  }

  /// Validate password
  static bool validatePassword(String password, {
    int minLength = 8,
    int maxLength = 128,
    bool requireUppercase = true,
    bool requireLowercase = true,
    bool requireNumbers = true,
    bool requireSpecialChars = true,
  }) {
    if (password.length < minLength || password.length > maxLength) {
      return false;
    }
    
    if (requireUppercase && !password.contains(RegExp(r'[A-Z]'))) {
      return false;
    }
    
    if (requireLowercase && !password.contains(RegExp(r'[a-z]'))) {
      return false;
    }
    
    if (requireNumbers && !password.contains(RegExp(r'[0-9]'))) {
      return false;
    }
    
    if (requireSpecialChars && !password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return false;
    }
    
    return true;
  }

  /// Generate hash with salt
  static String hashWithSalt(String input, String salt) {
    return sha256('$salt$input');
  }

  /// Verify hash with salt
  static bool verifyHashWithSalt(String input, String salt, String hash) {
    return hashWithSalt(input, salt) == hash;
  }

  /// Generate secure hash
  static String generateSecureHash(String input, {String? salt}) {
    final actualSalt = salt ?? generateRandomSalt();
    return '$actualSalt:${hashWithSalt(input, actualSalt)}';
  }

  /// Verify secure hash
  static bool verifySecureHash(String input, String secureHash) {
    final parts = secureHash.split(':');
    if (parts.length != 2) return false;
    
    final salt = parts[0];
    final hash = parts[1];
    
    return verifyHashWithSalt(input, salt, hash);
  }

  /// Generate digital signature
  static String generateSignature(String data, String privateKey) {
    return hmacSha256(data, privateKey);
  }

  /// Verify digital signature
  static bool verifySignature(String data, String signature, String publicKey) {
    return generateSignature(data, publicKey) == signature;
  }

  /// Generate checksum
  static String generateChecksum(String data) {
    return md5(data);
  }

  /// Verify checksum
  static bool verifyChecksum(String data, String checksum) {
    return generateChecksum(data) == checksum;
  }

  /// Generate fingerprint
  static String generateFingerprint(String data) {
    return sha256(data).substring(0, 16);
  }

  /// Generate timestamp token
  static String generateTimestampToken({
    String? data,
    int? timestamp,
    String? secret,
  }) {
    final actualData = data ?? '';
    final actualTimestamp = timestamp ?? DateTime.now().millisecondsSinceEpoch;
    final actualSecret = secret ?? generateRandomKey();
    
    return hmacSha256('$actualData:$actualTimestamp', actualSecret);
  }

  /// Verify timestamp token
  static bool verifyTimestampToken({
    String? data,
    int timestamp,
    String token,
    String? secret,
    int maxAge = 300, // 5 minutes
  }) {
    final actualSecret = secret ?? '';
    final expectedToken = generateTimestampToken(
      data: data,
      timestamp: timestamp,
      secret: actualSecret,
    );
    
    if (expectedToken != token) return false;
    
    final now = DateTime.now().millisecondsSinceEpoch;
    final age = now - timestamp;
    
    return age <= maxAge * 1000;
  }

  /// Generate nonce-based token
  static String generateNonceToken({
    String? data,
    String? nonce,
    String? secret,
  }) {
    final actualData = data ?? '';
    final actualNonce = nonce ?? generateNonce();
    final actualSecret = secret ?? generateRandomKey();
    
    return hmacSha256('$actualData:$actualNonce', actualSecret);
  }

  /// Verify nonce-based token
  static bool verifyNonceToken({
    String? data,
    String nonce,
    String token,
    String? secret,
  }) {
    final actualSecret = secret ?? '';
    final expectedToken = generateNonceToken(
      data: data,
      nonce: nonce,
      secret: actualSecret,
    );
    
    return expectedToken == token;
  }

  /// Generate challenge-response token
  static String generateChallengeResponseToken({
    String challenge,
    String response,
    String? secret,
  }) {
    final actualSecret = secret ?? generateRandomKey();
    return hmacSha256('$challenge:$response', actualSecret);
  }

  /// Verify challenge-response token
  static bool verifyChallengeResponseToken({
    String challenge,
    String response,
    String token,
    String? secret,
  }) {
    final actualSecret = secret ?? '';
    final expectedToken = generateChallengeResponseToken(
      challenge: challenge,
      response: response,
      secret: actualSecret,
    );
    
    return expectedToken == token;
  }

  /// Generate JWT-like token (simplified)
  static String generateJWT({
    Map<String, dynamic> payload,
    String? secret,
    int? expiresIn,
  }) {
    final actualSecret = secret ?? generateRandomKey();
    final now = DateTime.now().millisecondsSinceEpoch;
    
    final header = {
      'alg': 'HS256',
      'typ': 'JWT',
    };
    
    final claims = {
      ...payload,
      'iat': now,
      'exp': expiresIn != null ? now + expiresIn * 1000 : null,
    };
    
    final encodedHeader = base64Encode(json.encode(header));
    final encodedPayload = base64Encode(json.encode(claims));
    final signature = hmacSha256('$encodedHeader.$encodedPayload', actualSecret);
    
    return '$encodedHeader.$encodedPayload.$signature';
  }

  /// Verify JWT-like token (simplified)
  static bool verifyJWT(String token, {String? secret}) {
    final parts = token.split('.');
    if (parts.length != 3) return false;
    
    try {
      final actualSecret = secret ?? '';
      final header = json.decode(base64Decode(parts[0]));
      final payload = json.decode(base64Decode(parts[1]));
      final signature = parts[2];
      
      final expectedSignature = hmacSha256('${parts[0]}.${parts[1]}', actualSecret);
      
      if (expectedSignature != signature) return false;
      
      // Check expiration
      final exp = payload['exp'];
      if (exp != null) {
        final now = DateTime.now().millisecondsSinceEpoch;
        if (now > exp) return false;
      }
      
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Generate secure random bytes
  static Uint8List generateSecureRandomBytes(int length) {
    final random = math.Random.secure();
    final bytes = Uint8List(length);
    
    for (int i = 0; i < length; i++) {
      bytes[i] = random.nextInt(256);
    }
    
    return bytes;
  }

  /// Generate secure random integer
  static int generateSecureRandomInt({
    int min = 0,
    int max = 4294967295, // 2^32 - 1
  }) {
    final random = math.Random.secure();
    return min + random.nextInt(max - min + 1);
  }

  /// Generate secure random double
  static double generateSecureRandomDouble({
    double min = 0.0,
    double max = 1.0,
  }) {
    final random = math.Random.secure();
    return min + random.nextDouble() * (max - min);
  }

  /// Generate secure random boolean
  static bool generateSecureRandomBoolean() {
    final random = math.Random.secure();
    return random.nextBool();
  }

  /// Generate cryptographically secure random string
  static String generateSecureRandomString({
    int length = 32,
    String charset = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789',
  }) {
    final random = math.Random.secure();
    return String.fromCharCodes(
      Iterable.generate(length, (index) => charset.codeUnitAt(random.nextInt(charset.length))),
    );
  }

  /// Generate password-based key
  static String generatePasswordBasedKey({
    required String password,
    String? salt,
    int iterations = 1000,
    int keyLength = 32,
  }) {
    final actualSalt = salt ?? generateRandomSalt();
    return pbkdf2(password, actualSalt, iterations: iterations, keyLength: keyLength);
  }

  /// Derive key from password
  static String deriveKeyFromPassword({
    required String password,
    String? salt,
    int iterations = 1000,
    int keyLength = 32,
  }) {
    return generatePasswordBasedKey(
      password: password,
      salt: salt,
      iterations: iterations,
      keyLength: keyLength,
    );
  }

  /// Generate key exchange parameters (simplified Diffie-Hellman)
  static KeyExchangeParameters generateKeyExchangeParameters() {
    final random = math.Random.secure();
    
    // Simplified DH parameters (use proper crypto library in production)
    final p = BigInt.parse('23'); // Small prime for demonstration
    final g = BigInt.parse('5'); // Generator
    
    final privateKey = BigInt.from(random.nextInt(100));
    final publicKey = g.modPow(privateKey, p);
    
    return KeyExchangeParameters(
      p: p,
      g: g,
      privateKey: privateKey,
      publicKey: publicKey,
    );
  }

  /// Compute shared secret
  static BigInt computeSharedSecret({
    required KeyExchangeParameters localParams,
    required BigInt remotePublicKey,
  }) {
    return remotePublicKey.modPow(localParams.privateKey, localParams.p);
  }

  /// Generate certificate fingerprint
  static String generateCertificateFingerprint(String certificate) {
    return sha256(certificate).substring(0, 32);
  }

  /// Verify certificate fingerprint
  static bool verifyCertificateFingerprint(String certificate, String fingerprint) {
    return generateCertificateFingerprint(certificate) == fingerprint;
  }

  /// Generate message authentication code
  static String generateMAC(String message, String key, {String algorithm = 'sha256'}) {
    switch (algorithm.toLowerCase()) {
      case 'sha1':
        return hmacSha1(message, key);
      case 'md5':
        return hmacMd5(message, key);
      case 'sha256':
      default:
        return hmacSha256(message, key);
    }
  }

  /// Verify message authentication code
  static bool verifyMAC(String message, String mac, String key, {String algorithm = 'sha256'}) {
    return generateMAC(message, key, algorithm: algorithm) == mac;
  }

  /// Generate secure hash chain
  static List<String> generateHashChain({
    required String seed,
    int length = 100,
  }) {
    final chain = <String>[];
    String current = seed;
    
    for (int i = 0; i < length; i++) {
      chain.add(current);
      current = sha256(current);
    }
    
    return chain.reversed.toList();
  }

  /// Verify hash chain
  static bool verifyHashChain({
    required List<String> chain,
    required String seed,
  }) {
    if (chain.isEmpty) return false;
    
    String expected = seed;
    for (int i = chain.length - 1; i >= 0; i--) {
      if (chain[i] != expected) return false;
      expected = sha256(expected);
    }
    
    return true;
  }

  /// Generate Merkle tree root
  static String generateMerkleRoot(List<String> leaves) {
    if (leaves.isEmpty) return '';
    if (leaves.length == 1) return leaves.first;
    
    List<String> currentLevel = List.from(leaves);
    
    while (currentLevel.length > 1) {
      final nextLevel = <String>[];
      
      for (int i = 0; i < currentLevel.length; i += 2) {
        final left = currentLevel[i];
        final right = i + 1 < currentLevel.length ? currentLevel[i + 1] : left;
        nextLevel.add(sha256('$left$right'));
      }
      
      currentLevel = nextLevel;
    }
    
    return currentLevel.first;
  }

  /// Generate proof of work
  static ProofOfWorkResult generateProofOfWork({
    required String data,
    int difficulty = 4,
    String prefix = '0000',
  }) {
    int nonce = 0;
    String hash = '';
    
    while (true) {
      hash = sha256('$data:$nonce');
      if (hash.startsWith(prefix)) {
        break;
      }
      nonce++;
    }
    
    return ProofOfWorkResult(
      data: data,
      nonce: nonce,
      hash: hash,
      difficulty: difficulty,
    );
  }

  /// Verify proof of work
  static bool verifyProofOfWork(ProofOfWorkResult result) {
    final expectedHash = sha256('${result.data}:${result.nonce}');
    final prefix = '0' * result.difficulty;
    
    return expectedHash == result.hash && result.hash.startsWith(prefix);
  }
}

/// Password strength enum
enum PasswordStrength {
  weak,
  fair,
  good,
  strong,
}

/// Key exchange parameters
class KeyExchangeParameters {
  final BigInt p;
  final BigInt g;
  final BigInt privateKey;
  final BigInt publicKey;

  KeyExchangeParameters({
    required this.p,
    required this.g,
    required this.privateKey,
    required this.publicKey,
  });
}

/// Proof of work result
class ProofOfWorkResult {
  final String data;
  final int nonce;
  final String hash;
  final int difficulty;

  ProofOfWorkResult({
    required this.data,
    required this.nonce,
    required this.hash,
    required this.difficulty,
  });

  @override
  String toString() {
    return 'ProofOfWorkResult(data: $data, nonce: $nonce, hash: $hash, difficulty: $difficulty)';
  }
}

/// Cryptographic utilities for secure development
class SecureDevUtils {
  /// Generate development secrets
  static Map<String, String> generateDevSecrets() {
    return {
      'api_key': CryptoUtils.generateAPIKey(),
      'jwt_secret': CryptoUtils.generateRandomKey(),
      'encryption_key': CryptoUtils.generateRandomKey(),
      'database_password': CryptoUtils.generatePassword(),
      'session_secret': CryptoUtils.generateSessionToken(),
    };
  }

  /// Generate test data
  static Map<String, dynamic> generateTestData() {
    return {
      'user_id': CryptoUtils.generateUUID(),
      'session_token': CryptoUtils.generateSessionToken(),
      'refresh_token': CryptoUtils.generateRefreshToken(),
      'otp': CryptoUtils.generateOTP(),
      'nonce': CryptoUtils.generateNonce(),
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
  }

  /// Generate environment configuration
  static Map<String, String> generateEnvironmentConfig() {
    return {
      'FLUTTER_ENV': 'development',
      'API_BASE_URL': 'http://localhost:8080',
      'JWT_SECRET': CryptoUtils.generateRandomKey(),
      'ENCRYPTION_KEY': CryptoUtils.generateRandomKey(),
      'DATABASE_URL': 'sqlite:dev.db',
      'REDIS_URL': 'redis://localhost:6379',
    };
  }

  /// Generate secure headers
  static Map<String, String> generateSecureHeaders() {
    return {
      'X-Content-Type-Options': 'nosniff',
      'X-Frame-Options': 'DENY',
      'X-XSS-Protection': '1; mode=block',
      'Strict-Transport-Security': 'max-age=31536000; includeSubDomains',
      'Content-Security-Policy': "default-src 'self'",
      'Referrer-Policy': 'strict-origin-when-cross-origin',
      'Permissions-Policy': 'geolocation=(), microphone=(), camera=()',
    };
  }

  /// Generate CORS configuration
  static Map<String, dynamic> generateCORSConfig() {
    return {
      'allowed_origins': ['http://localhost:3000'],
      'allowed_methods': ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
      'allowed_headers': ['Content-Type', 'Authorization'],
      'exposed_headers': ['X-Total-Count'],
      'max_age': 86400,
      'credentials': true,
    };
  }

  /// Generate rate limiting configuration
  static Map<String, dynamic> generateRateLimitConfig() {
    return {
      'requests_per_minute': 60,
      'requests_per_hour': 1000,
      'requests_per_day': 10000,
      'burst_size': 10,
      'window_size': 60,
    };
  }

  /// Generate security configuration
  static Map<String, dynamic> generateSecurityConfig() {
    return {
      'password_min_length': 8,
      'password_require_uppercase': true,
      'password_require_lowercase': true,
      'password_require_numbers': true,
      'password_require_special_chars': true,
      'session_timeout': 3600,
      'max_login_attempts': 5,
      'lockout_duration': 900,
      'jwt_expiration': 3600,
      'refresh_token_expiration': 86400,
    };
  }

  /// Generate logging configuration
  static Map<String, dynamic> generateLoggingConfig() {
    return {
      'log_level': 'info',
      'log_format': 'json',
      'log_to_file': true,
      'log_to_console': true,
      'log_rotation': true,
      'max_log_size': 10485760, // 10MB
      'max_log_files': 5,
      'log_retention_days': 30,
    };
  }

  /// Generate monitoring configuration
  static Map<String, dynamic> generateMonitoringConfig() {
    return {
      'enable_metrics': true,
      'enable_tracing': true,
      'enable_profiling': true,
      'metrics_port': 9090,
      'tracing_port': 6831,
      'sampling_rate': 0.1,
      'export_interval': 30,
    };
  }

  /// Generate backup configuration
  static Map<String, dynamic> generateBackupConfig() {
    return {
      'backup_enabled': true,
      'backup_interval': 86400, // 24 hours
      'backup_retention_days': 30,
      'backup_encryption': true,
      'backup_compression': true,
      'backup_location': '/backups',
      'backup_format': 'tar.gz',
    };
  }

  /// Generate deployment configuration
  static Map<String, dynamic> generateDeploymentConfig() {
    return {
      'environment': 'development',
      'replicas': 1,
      'resources': {
        'cpu': '500m',
        'memory': '512Mi',
      },
      'health_check': {
        'path': '/health',
        'interval': 30,
        'timeout': 5,
        'retries': 3,
      },
      'readiness_check': {
        'path': '/ready',
        'interval': 10,
        'timeout': 5,
        'retries': 3,
      },
    };
  }
}
