import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/features/auth/resetPassword/model/resetPasswordModel.dart';
import 'package:responsive_online_shopping_uil/features/auth/resetPassword/services/reset_password_services.dart';

class ResetPasswordRepository {
  ResetPasswordRepository(this._resetPasswordServices);
  final ResetPasswordServices _resetPasswordServices;
  Future<ResetPasswordModel> resetPassword({
    required String email,
    required BuildContext context,
    required String newPassword,
  }) async {
    try {
      final reponse = await _resetPasswordServices.resetPassword(
        email: email,
        newPassword: newPassword,
        context: context,
      );
      final forgotPassword = ResetPasswordModel.fromMap(reponse);
      return forgotPassword;
    } catch (error) {
      throw Exception('something went wrong $error');
    }
  }
}
