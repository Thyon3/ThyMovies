import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/model/verifyOtpModel.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/repository/verify_otp_repository.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/services/verfiy_otp_services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'verify_otp_controller.g.dart';

@riverpod
class VerifyOtpController extends _$VerifyOtpController {
  Future<VerifyOtpModel?> build() async {
    return null;
  }

  VerifyOtpRepository verifyPasswordRepo = VerifyOtpRepository(
    VerfiyOtpServices(),
  );

  Future<void> verifyOtp({
    required String email,
    required BuildContext context,
    required String otp,
  }) async {
    state = const AsyncValue.loading();
    try {
      final response = await verifyPasswordRepo.verfiyOtp(
        email: email,
        context: context,
        otp: otp,
      );
      state = AsyncData(response);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
