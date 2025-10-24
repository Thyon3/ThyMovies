import 'dart:convert';
import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class FollowersData extends Equatable {
  final List<User> followers;
  final int followersCount;

  FollowersData({required this.followers, required this.followersCount});

  @override
  List<Object> get props => [followers, followersCount];

  factory FollowersData.fromMap(Map<String, dynamic> map) {
    return FollowersData(
      followers:
          map['followers'] != null
              ? List<User>.from(
                (map['followers'] as List).map(
                  (x) => User.fromMap(x as Map<String, dynamic>),
                ),
              )
              : [],
      followersCount: map['followersCount'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'followers': followers.map((x) => x.toMap()).toList(),
    'followersCount': followersCount,
  };
}
