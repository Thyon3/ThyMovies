import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/features/auth/forgotPassword/model/forgotPassword.dart';
import 'package:responsive_online_shopping_uil/features/auth/forgotPassword/services/forgotPassword_service.dart';
import 'package:responsive_online_shopping_uil/features/auth/forgotPassword/model/forgotPassword.dart';
import 'package:responsive_online_shopping_uil/features/auth/view/forgot_password.dart';

class ForgotpasswordRepository {
  ForgotpasswordRepository(this._forgotpasswordService);
  final ForgotpasswordService _forgotpasswordService;
  Future<ForgotPasswordModel> forgotPassword({
    required String email,
    required BuildContext context,
  }) async {
    try {
      final reponse = await _forgotpasswordService.forgotPassword(
        email: email,
        context: context,
      );
      final forgotPassword = ForgotPasswordModel.fromMap(reponse);
      return forgotPassword;
    } catch (error) {
      throw Exception('something went wrong $error');
    }
  }
}
