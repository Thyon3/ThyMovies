import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/follows/model/followers_data.dart';
import 'package:responsive_online_shopping_uil/features/follows/model/following_data.dart';
import 'package:responsive_online_shopping_uil/features/follows/repository/follows_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'following_controller.g.dart';

@Riverpod(keepAlive: true)
class FollowsController extends _$FollowsController {
  final _repo = locator<FollowsRepository>();

  @override
  Future<(FollowersData?, FollowingData?)> build() async {
    debugPrint('FollowsController build: Initializing');
    state = const AsyncValue.loading();
    try {
      final followers = await _repo.getFollowers().timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Followers fetch timed out'),
      );
      final following = await _repo.getFollowing().timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Following fetch timed out'),
      );
      state = AsyncValue.data((followers, following));
      debugPrint(
        'FollowsController build: Success - Followers: ${followers.followersCount}, Following: ${following.followingCount}',
      );
      return (followers, following);
    } catch (err, st) {
      state = AsyncValue.error(err, st);
      debugPrint('FollowsController build: Error - $err');
      return (null, null);
    }
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    debugPrint('FollowsController load: Fetching followers and following');
    try {
      final followers = await _repo.getFollowers().timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Followers fetch timed out'),
      );
      final following = await _repo.getFollowing().timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Following fetch timed out'),
      );
      state = AsyncValue.data((followers, following));
      debugPrint(
        'FollowsController load: Success - Followers: ${followers.followersCount}, Following: ${following.followingCount}',
      );
    } catch (err, st) {
      state = AsyncValue.error(err, st);
      debugPrint('FollowsController load: Error - $err');
    }
  }

  Future<void> getFollowers() async {
    state = const AsyncValue.loading();
    debugPrint('FollowsController getFollowers: Fetching');
    try {
      final followersResult = await _repo.getFollowers().timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Followers fetch timed out'),
      );
      final (_, currentFollowing) = state.value ?? (null, null);
      state = AsyncValue.data((followersResult, currentFollowing));
      debugPrint(
        'FollowsController getFollowers: Success - Followers: ${followersResult.followersCount}',
      );
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      debugPrint('FollowsController getFollowers: Error - $error');
    }
  }

  Future<void> getFollowing() async {
    state = const AsyncValue.loading();
    debugPrint('FollowsController getFollowing: Fetching');
    try {
      final followingResult = await _repo.getFollowing().timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Following fetch timed out'),
      );
      final (currentFollowers, _) = state.value ?? (null, null);
      state = AsyncValue.data((currentFollowers, followingResult));
      debugPrint(
        'FollowsController getFollowing: Success - Following: ${followingResult.followingCount}',
      );
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
      debugPrint('FollowsController getFollowing: Error - $error');
    }
  }
}
