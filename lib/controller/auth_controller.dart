import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    //get the constants saved in the shared preference
    final prefs = await SharedPreferences.getInstance();
    final isFirstTime = prefs.getBool('isFirstTime') ?? true;
    final loggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isFirstTime) {
      return AuthState.firstTime;
    } else if (loggedIn) {
      return AuthState.loggedIn;
    } else {
      return AuthState.loggedOut;
    }
  }

  Future<void> setIsFirstTime() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isFirstTime', false);
    state = AsyncData(AuthState.firstTime);
  }

  Future<void> logOut() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isLoggedIn', false);
    state = AsyncData(AuthState.loggedOut);
  }

  Future<void> logIn() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isLoggedIn', true);
    state = AsyncData(AuthState.loggedIn);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

enum AuthState { loggedIn, firstTime, loggedOut }
