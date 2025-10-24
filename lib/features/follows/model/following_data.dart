import 'dart:convert';
import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class FollowingData extends Equatable {
  final List<User> following;
  final int followingCount;

  FollowingData({required this.following, required this.followingCount});

  @override
  List<Object> get props => [following, followingCount];

  factory FollowingData.fromMap(Map<String, dynamic> map) {
    return FollowingData(
      following:
          map['following'] != null
              ? List<User>.from(
                (map['following'] as List).map(
                  (x) => User.fromMap(x['follower'] as Map<String, dynamic>),
                ),
              )
              : [],
      followingCount: map['followingCount'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'following': following.map((x) => x.toMap()).toList(),
    'followingCount': followingCount,
  };
}
