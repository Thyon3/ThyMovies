import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/model/verifyOtpModel.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/services/verfiy_otp_services.dart';

class VerifyOtpRepository {
  VerifyOtpRepository(this._VerfiyOtpServices);
  final VerfiyOtpServices _VerfiyOtpServices;
  Future<VerifyOtpModel> verfiyOtp({
    required String email,
    required BuildContext context,
    required String otp,
  }) async {
    try {
      final reponse = await _VerfiyOtpServices.verifyOtp(
        email: email,
        otp: otp,
        context: context,
      );
      final forgotPassword = VerifyOtpModel.fromMap(reponse);
      return forgotPassword;
    } catch (error) {
      throw Exception('something went wrong $error');
    }
  }
}
