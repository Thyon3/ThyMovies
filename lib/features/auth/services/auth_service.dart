import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class AuthService {
  final baseUri = ApiConstants.baseUrl;

  final headers = ApiConstants.headers;
  final errorHandler = locator<Utils>();

  Future<User> signUp(
    String name,
    String email,
    String password,
    BuildContext context,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUri/auth/signUp'),
      body: json.encode({'name': name, 'password': password, 'email': email}),
      headers: headers,
    );

    errorHandler.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {
        errorHandler.showSanckBar(
          context,
          'Account Succefully Created✅.Please Login',
        );
        context.go('/login');
      },
    );

    if (response.statusCode == 201) {
      return User.fromJson(json.decode(response.body));
    } else {
      throw Exception('Sign up failed: ${response.body}');
    }
  }

  //verify otp

  // reset password

  Future<User> signIn(
    String email,
    String password,
    BuildContext context,
  ) async {
    final response = await http.post(
      Uri.parse('${ApiConstants.baseUrl}/auth/login'),
      body: json.encode({'email': email, "password": password}),
      headers: ApiConstants.headers,
    );
    errorHandler.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {
        errorHandler.showSanckBar(context, 'Successfully Logged in✅');
        context.go('/appMainScreen');
      },
    );
    if (response.statusCode == 200) {
      return User.fromJson(json.decode(response.body));
    } else {
      throw Exception('login failed , ${response.body}');
    }
  }
}
