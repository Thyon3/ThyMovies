import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/follows/model/followers_data.dart';
import 'package:responsive_online_shopping_uil/features/follows/model/following_data.dart';
import 'package:responsive_online_shopping_uil/features/follows/services/follows_services.dart';

class FollowsRepository {
  final FollowsServices _followsServices;
  FollowsRepository(this._followsServices);

  Future<Map<String, dynamic>> toggleFollower({
    required String userId,
    required BuildContext context,
  }) async {
    try {
      final result = await _followsServices.toggleFollower(
        userId: userId,
        context: context,
      );
      debugPrint('Toggle Follower Result: $result');
      return result;
    } catch (error) {
      debugPrint('Toggle Follower Error: $error');
      throw Exception('Failed to toggle follow: $error');
    }
  }

  Future<FollowersData> getFollowers() async {
    try {
      final result = await _followsServices.getFollowers();
      if (result.isEmpty) {
        debugPrint('Get Followers: Empty response received');
        throw Exception('Empty response for followers');
      }
      final followersData = FollowersData.fromMap(result);
      debugPrint('Get Followers Parsed: ${followersData.followersCount}');
      return followersData;
    } catch (error) {
      debugPrint('Get Followers Error: $error');
      throw Exception('Failed to get followers: $error');
    }
  }

  Future<FollowingData> getFollowing() async {
    try {
      final result = await _followsServices.getFollowing();
      if (result.isEmpty) {
        debugPrint('Get Following: Empty response received');
        throw Exception('Empty response for following');
      }
      final followingData = FollowingData.fromMap(result);
      debugPrint('Get Following Parsed: ${followingData.followingCount}');
      return followingData;
    } catch (error) {
      debugPrint('Get Following Error: $error');
      throw Exception('Failed to get following: $error');
    }
  }
}
