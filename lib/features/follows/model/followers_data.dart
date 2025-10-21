// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class FollowersData extends Equatable {
  final List<User> followers;
  final int followersCount;

  FollowersData({required this.followers, required this.followersCount});
  @override
  // TODO: implement props
  List<Object> get props => [followers, followersCount];

  FollowersData copyWith({List<User>? followers, int? followersCount}) {
    return FollowersData(
      followers: followers ?? this.followers,
      followersCount: followersCount ?? this.followersCount,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'followers': followers.map((x) => x.toMap()).toList(),
      'followersCount': followersCount,
    };
  }

  factory FollowersData.fromMap(Map<String, dynamic> map) {
    return FollowersData(
      followers: List<User>.from(
        (map['followers'] as List<int>).map<User>(
          (x) => User.fromMap(x as Map<String, dynamic>),
        ),
      ),
      followersCount: map['followersCount'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory FollowersData.fromJson(String source) =>
      FollowersData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;
}
