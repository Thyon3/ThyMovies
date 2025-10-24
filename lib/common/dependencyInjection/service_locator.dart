import 'package:flutter/rendering.dart';
import 'package:get_it/get_it.dart';
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';
import 'package:responsive_online_shopping_uil/features/auth/forgotPassword/repository/forgotPassword_repository.dart';
import 'package:responsive_online_shopping_uil/features/auth/forgotPassword/services/forgotPassword_service.dart';
import 'package:responsive_online_shopping_uil/features/auth/repositories/auth_repository.dart';
import 'package:responsive_online_shopping_uil/features/auth/services/auth_service.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/services/verfiy_otp_services.dart';
import 'package:responsive_online_shopping_uil/features/auth/view/verify_otp.dart';
import 'package:responsive_online_shopping_uil/features/books/repository/book_repository.dart';
import 'package:responsive_online_shopping_uil/features/books/services/book_services.dart';
import 'package:responsive_online_shopping_uil/features/comments/repository/comment_repository.dart';
import 'package:responsive_online_shopping_uil/features/comments/services/comment_services.dart';
import 'package:responsive_online_shopping_uil/features/follows/repository/follows_repository.dart';
import 'package:responsive_online_shopping_uil/features/follows/services/follows_services.dart';
import 'package:responsive_online_shopping_uil/features/profile/repository/profile_edit_repository.dart';
import 'package:responsive_online_shopping_uil/features/profile/services/profile_edit_services.dart';
import 'package:responsive_online_shopping_uil/services/socket_services.dart';

final locator = GetIt.instance;

void setUp() {
  locator.registerLazySingleton<AuthService>(() => AuthService());
  locator.registerLazySingleton<Utils>(() => Utils());
  locator.registerLazySingleton<AuthRepository>(
    () => AuthRepository(AuthService()),
  );
  locator.registerLazySingleton<BookServices>(() => BookServices());
  locator.registerLazySingleton(() => BookRepository(BookServices()));
  locator.registerLazySingleton(() => SocketService());
  locator.registerLazySingleton(() => CommentServices());
  locator.registerLazySingleton(() => CommentRepository(CommentServices()));
  locator.registerLazySingleton(() => ProfileEditServices());
  locator.registerLazySingleton<ProfileEditRepository>(
    () => ProfileEditRepository(ProfileEditServices()),
  );
  locator.registerLazySingleton<FollowsServices>(() => FollowsServices());
  locator.registerLazySingleton<FollowsRepository>(
    () => FollowsRepository(FollowsServices()),
  );
  locator.registerLazySingleton<ForgotpasswordService>(
    () => ForgotpasswordService(),
  );
  locator.registerLazySingleton<ForgotpasswordRepository>(
    () => ForgotpasswordRepository(ForgotpasswordService()),
  );
}
