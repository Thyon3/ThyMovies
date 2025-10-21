import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:responsive_online_shopping_uil/features/profile/services/profile_edit_services.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class ProfileEditRepository {
  ProfileEditRepository(this._profileEditService);
  final ProfileEditServices _profileEditService;

  // get your profile

  Future<User> getYourProfile() async {
    try {
      final response = await _profileEditService.getYourProfile();
      final currentUser = User.fromMap(response);
      return currentUser;
    } catch (error) {
      print(error);
      throw Exception('unalble to load profile $error');
    }
  }

  // update profile

  Future<User> updateProfile({
    required String name,
    required File image,
    required BuildContext context,
  }) async {
    try {
      final result = await _profileEditService.updateProfile(
        context: context,
        name: name,
        image: image,
      );
      final user = User.fromMap(result);
      return user;
    } catch (error) {
      print(error);
      throw Exception('failed to update profile');
    }
  }
}
