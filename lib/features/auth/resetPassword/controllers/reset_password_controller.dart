import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:responsive_online_shopping_uil/features/auth/resetPassword/model/resetPasswordModel.dart';
import 'package:responsive_online_shopping_uil/features/auth/resetPassword/repository/reset_password_repository.dart';
import 'package:responsive_online_shopping_uil/features/auth/resetPassword/services/reset_password_services.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/model/verifyOtpModel.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/repository/verify_otp_repository.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/services/verfiy_otp_services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reset_password_controller.g.dart';

@riverpod
class ResetPasswordController extends _$ResetPasswordController {
  Future<ResetPasswordModel?> build() async {
    return null;
  }

  ResetPasswordRepository resetPasswordRepo = ResetPasswordRepository(
    ResetPasswordServices(),
  );

  Future<void> resetPassword({
    required String email,
    required BuildContext context,
    required String newPassword,
  }) async {
    state = const AsyncValue.loading();
    try {
      final response = await resetPasswordRepo.resetPassword(
        email: email,
        context: context,
        newPassword: newPassword,
      );
      state = AsyncData(response);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
