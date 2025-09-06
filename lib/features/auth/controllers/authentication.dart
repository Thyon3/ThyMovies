import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/common/application/cache_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    final prefs = await SharedPreferences.getInstance();
    bool isFirstTime = CacheHelper(prefs).knowWhetherIsItYourFirstTimeOrNot();
    final String? token = CacheHelper(prefs).getSessionToken();
    if (isFirstTime) {
      return AuthState.firstTime;
    } else if (token != null) {
      return AuthState.loggedIn;
    } else {
      return AuthState.loggedOut;
    }
  }

  Future<void> setIsFirstTime() async {
    final prefs = await SharedPreferences.getInstance();
    CacheHelper(prefs).cacheFirstTime();
  }

  Future<void> logOut() async {
    final prefs = await SharedPreferences.getInstance();
    CacheHelper(prefs).resetSession();
  }

  Future<void> logIn(String token) async {
    final prefs = await SharedPreferences.getInstance();
    CacheHelper(prefs).cacheUserToken(token);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

enum AuthState { loggedIn, firstTime, loggedOut }
