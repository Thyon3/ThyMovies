// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class FollowingData extends Equatable {
  final List<User> following;
  final int followingCount;

  FollowingData({required this.following, required this.followingCount});

  @override
  // TODO: implement props
  List<Object> get props => [following, followingCount];

  FollowingData copyWith({List<User>? following, int? followingCount}) {
    return FollowingData(
      following: following ?? this.following,
      followingCount: followingCount ?? this.followingCount,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'following': following.map((x) => x.toMap()).toList(),
      'followingCount': followingCount,
    };
  }

  factory FollowingData.fromMap(Map<String, dynamic> map) {
    return FollowingData(
      following: List<User>.from(
        (map['following'] as List<int>).map<User>(
          (x) => User.fromMap(x as Map<String, dynamic>),
        ),
      ),
      followingCount: map['followingCount'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory FollowingData.fromJson(String source) =>
      FollowingData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;
}
