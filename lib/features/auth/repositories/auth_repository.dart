import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_online_shopping_uil/features/auth/services/auth_service.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class AuthRepository {
  AuthRepository(this._authService);
  final AuthService _authService;

  Future<User> signUp(
    String name,
    String email,
    String password,
    BuildContext context,
  ) async {
    return _authService.signUp(name, email, password, context);
  }

  Future<User> login(
    String email,
    String password,
    BuildContext context,
  ) async {
    return _authService.signIn(email, password, context);
  }
}
