import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/common/application/cache_helper.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

enum AuthState { loggedIn, firstTime, loggedOut }

class AuthController extends AsyncNotifier<AuthState> {
  late final CacheHelper _cacheHelper;

  @override
  Future<AuthState> build() async {
    _cacheHelper = CacheHelper(const FlutterSecureStorage());

    final isFirstTime = await _cacheHelper.isFirstTime();
    final token = await _cacheHelper.getSessionToken();

    if (isFirstTime) {
      return AuthState.firstTime;
    } else if (token != null) {
      return AuthState.loggedIn;
    } else {
      return AuthState.loggedOut;
    }
  }

  Future<void> setIsFirstTime() async {
    await _cacheHelper.setFirstTimeFalse();
    final token = await _cacheHelper.getSessionToken();
    if (token != null) {
      state = const AsyncValue.data(AuthState.loggedIn);
    } else {
      state = const AsyncValue.data(AuthState.loggedOut);
    }
  }

  Future<void> logIn(String token) async {
    await _cacheHelper.cacheUserToken(token);
    state = const AsyncValue.data(AuthState.loggedIn);
  }

  Future<void> logOut() async {
    await _cacheHelper.resetSession();
    state = const AsyncValue.data(AuthState.loggedOut);
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, AuthState>(
  AuthController.new,
);
