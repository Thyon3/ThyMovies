import "package:shared_preferences/shared_preferences.dart";
import 'package:flutter/material.dart';

class CacheHelper {
  const CacheHelper(this._prefs);

  final SharedPreferences _prefs;

  //
  static const _sessionTokenKey = 'userToken';
  static const _userIdkey = 'userId';
  static const _firstTimeKey = 'isItYourFirstTime';

  // now we will have the function

  Future<bool> cacheUserToken(String token) async {
    try {
      await _prefs.setString(_sessionTokenKey, token);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> cacheUserId(String userId) async {
    try {
      await _prefs.setString(_userIdkey, userId);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> cacheFirstTime() async {
    await _prefs.setBool(_firstTimeKey, false);
  }

  String? getSessionToken() {
    final _token = _prefs.getString(_sessionTokenKey);
    return _token;
  }

  String? getUserId() {
    final _userId = _prefs.getString(_userIdkey);
    return _userId;
  }

  Future<void> resetSession() async {
    // reset the session or just remove the sharedpreference variables

    await _prefs.remove(_sessionTokenKey);
    await _prefs.remove(_userIdkey);
  }

  bool knowWhetherIsItYourFirstTimeOrNot() {
    final value = _prefs.getBool(_firstTimeKey);
    return value ?? true;
  }
}
