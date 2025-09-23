import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CacheHelper {
  final FlutterSecureStorage _storage;

  CacheHelper(this._storage);

  // Keys
  static const String _isFirstTimeKey = 'isFirstTime';
  static const String _authTokenKey = 'auth_token';

  /// Returns true if app is opened for the first time
  Future<bool> isFirstTime() async {
    final value = await _storage.read(key: _isFirstTimeKey);
    return value == null;
  }

  /// Mark onboarding as completed
  Future<void> setFirstTimeFalse() async {
    await _storage.write(key: _isFirstTimeKey, value: 'false');
  }

  /// Get saved session token
  Future<String?> getSessionToken() async {
    return await _storage.read(key: _authTokenKey);
  }

  /// Save session token
  Future<void> cacheUserToken(String token) async {
    await _storage.write(key: _authTokenKey, value: token);
  }

  /// Clear everything (logout + mark first time as false)
  Future<void> resetSession() async {
    await _storage.delete(key: _authTokenKey);
    await _storage.write(key: _isFirstTimeKey, value: 'false');
  }
}
