import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';
import 'package:responsive_online_shopping_uil/features/auth/repositories/auth_repository.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_provider.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  final authRepository = locator<AuthRepository>();

  @override
  Future<User?> build() async {
    return null; // default no user
  }

  // signUp
  Future<void> signUp(
    String name,
    String email,
    String password,
    BuildContext context,
  ) async {
    state = const AsyncValue.loading();
    try {
      final user = await authRepository.signUp(name, email, password, context);
      state = AsyncValue.data(user);
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }

  // login
  Future<void> login(
    String email,
    String password,
    BuildContext context,
  ) async {
    state = const AsyncValue.loading();
    try {
      final user = await authRepository.login(email, password, context);
      if (user.token != null) {
        await ref.read(authControllerProvider.notifier).logIn(user.token!);
      }

      state = AsyncValue.data(user);
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }

  // logout
  Future<void> logout() async {
    try {
      // final currentUser = await future;
      // if (currentUser?.token != null) {
      //   await authRepository.logout(currentUser!.token!);
      // }

      // clear global auth state
      await ref.read(authControllerProvider.notifier).logOut();

      state = const AsyncValue.data(null);
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }
}
