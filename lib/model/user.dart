// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({
    this.token,
    required this.name,
    required this.email,
    this.profileImage =
        'https://static.icons8.com/make/static/images/profile-picture-maker/profile-picture-maker-8c1a77.webp',
  });
  final String? token;
  final String name;
  final String email;
  final String? profileImage;

  @override
  List<Object> get props => [name, email];

  User copyWith({
    String? token,
    String? name,
    String? email,
    String? profileImage,
  }) {
    return User(
      token: token ?? this.token,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': token,
      'name': name,
      'email': email,
      'profileImage': profileImage,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      token: map['token'] != null ? map['token'] as String : null,

      name: map['name']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
      profileImage: map['profileImage']?.toString() ?? '',
    );
  }
  factory User.empty() => const User(
    token: '',
    name: 'Guest User',
    email: '',
    profileImage: 'assets/images/default_profile.png',
  );

  @override
  bool get stringify => true;

  String toJson() => json.encode(toMap());

  factory User.fromJson(String source) =>
      User.fromMap(json.decode(source) as Map<String, dynamic>);
}

final User user = User(
  email: 'asnakemengesha79@gmail.com',
  name: 'Thyon',
  profileImage: 'assets/images/image.png',
);
final User userOne = User(
  email: 'asnakemengesha80@gmail.com',
  name: 'Asnake',
  profileImage: 'assets/images/image.png',
);
