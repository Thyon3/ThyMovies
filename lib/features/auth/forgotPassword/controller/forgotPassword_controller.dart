import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/auth/forgotPassword/model/forgotPassword.dart';
import 'package:responsive_online_shopping_uil/features/auth/forgotPassword/repository/forgotPassword_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'forgotPassword_controller.g.dart';

@riverpod
class ForgotpasswordController extends _$ForgotpasswordController {
  Future<ForgotPasswordModel?> build() async {
    return null;
  }

  final forgotPassswordRepo = locator<ForgotpasswordRepository>();

  Future<void> forgotPassword({
    required String email,
    required BuildContext context,
  }) async {
    state = const AsyncValue.loading();
    try {
      final response = await forgotPassswordRepo.forgotPassword(
        email: email,
        context: context,
      );
      state = AsyncData(response);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
