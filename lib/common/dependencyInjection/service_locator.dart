import 'package:get_it/get_it.dart';
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';
import 'package:responsive_online_shopping_uil/features/auth/repositories/auth_repository.dart';
import 'package:responsive_online_shopping_uil/features/auth/services/auth_service.dart';

final locator = GetIt.instance;

void setUp() {
  locator.registerLazySingleton<AuthService>(() => AuthService());
  locator.registerLazySingleton<Utils>(() => Utils());
  locator.registerLazySingleton<AuthRepository>(
    () => AuthRepository(AuthService()),
  );
}
