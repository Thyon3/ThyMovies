import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthController extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    //get the constants saved in the shared preference
    return AuthState.firstTime;
  }
}

enum AuthState { loggedIn, firstTime, loggedOut }
