import 'dart:io';

import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/profile/repository/profile_edit_repository.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'update_profile.g.dart';

@riverpod
class UpdateProfile extends _$UpdateProfile {
  Future<User?> build() async {
    return null;
  }

  late final ProfileEditRepository _profileRepo =
      locator<ProfileEditRepository>();

  // update profile

  Future<void> updateProfile({
    required String name,
    required File image,
    required BuildContext context,
  }) async {
    state = const AsyncLoading();
    try {
      final resposne = await _profileRepo.updateProfile(
        name: name,
        image: image,
        context: context,
      );
      state = AsyncData(resposne);
      ;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
