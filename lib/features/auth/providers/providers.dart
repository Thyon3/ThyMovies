import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:responsive_online_shopping_uil/features/auth/repositories/auth_repository.dart';
import 'package:responsive_online_shopping_uil/features/auth/services/auth_service.dart';

part 'providers.g.dart';

@riverpod
AuthService authService(ref) => AuthService();

@riverpod
AuthRepository authRepository(ref) =>
    AuthRepository(ref.watch(authServiceProvider));
