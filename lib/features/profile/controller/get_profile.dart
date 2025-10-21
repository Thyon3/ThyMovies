import 'dart:io';

import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/profile/repository/profile_edit_repository.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_profile.g.dart';

@riverpod
class GetProfile extends _$GetProfile {
  Future<User?> build() async {
    return await _profileRepo.getYourProfile();
  }

  late final ProfileEditRepository _profileRepo =
      locator<ProfileEditRepository>();

  // get user profile

  Future<void> getProfile() async {
    state = const AsyncLoading();
    try {
      final response = await _profileRepo.getYourProfile();
      state = AsyncData(response);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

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
      getProfile();
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
