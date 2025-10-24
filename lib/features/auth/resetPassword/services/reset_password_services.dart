import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';

class ResetPasswordServices {
  final errorHandler = locator<Utils>();
  // forgot password
  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String newPassword,
    required BuildContext context,
  }) async {
    final baseUrl = ApiConstants.authBaseUrl;
    final url = Uri.parse('$baseUrl/resetPassword');
    final requestBody = jsonEncode({
      "newPassword": newPassword,
      "email": email,
    });
    final response = await http.post(
      url,
      headers: ApiConstants.headers,
      body: requestBody,
    );

    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid Json from the server $error');
    }
    errorHandler.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {
        Fluttertoast.showToast(
          msg: decoded['message'],
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP, // TOP, CENTER
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0,
        );
        // redirect the user to the verify otp screen
        context.go('/login');
      },
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return {};
    } else {
      // Non-success status - try to extract message
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception(
        'Failed to reset your password (${response.statusCode}): $message',
      );
    }
  }
}
