// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String? token;
  final String id;
  final String name;
  final String email;
  final String profileImage;

  const User({
    this.token,
    required this.id,
    required this.name,
    required this.email,
    this.profileImage =
        'https://static.icons8.com/make/static/images/profile-picture-maker/profile-picture-maker-8c1a77.webp',
  });

  /// --- Equatable setup for easy comparison ---
  @override
  List<Object> get props => [id, name, email, profileImage];

  /// --- Default empty user for fallback cases ---
  factory User.empty() => const User(
    id: 'unknown_id',
    name: 'Guest User',
    email: 'guest@example.com',
    profileImage: 'assets/images/default_profile.png',
  );

  /// --- Safe copyWith function ---
  User copyWith({
    String? token,
    String? id,
    String? name,
    String? email,
    String? profileImage,
  }) {
    return User(
      token: token ?? this.token,
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
    );
  }

  /// --- Convert User to Map (for API or storage) ---
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': token,
      'id': id,
      'name': name,
      'email': email,
      'profileImage': profileImage,
    };
  }

  /// --- Safely parse User from Map (handles missing or null values) ---
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      token: map['token']?.toString(),
      id:
          (map['id'] ?? map['_id'] ?? '').toString().isNotEmpty
              ? (map['id'] ?? map['_id']).toString()
              : 'unknown_id',
      name: (map['name'] ?? 'Unknown User').toString(),
      email: (map['email'] ?? 'noemail@example.com').toString(),
      profileImage:
          (map['profileImage'] ??
                  'https://static.icons8.com/make/static/images/profile-picture-maker/profile-picture-maker-8c1a77.webp')
              .toString(),
    );
  }

  /// --- JSON serialization helpers ---
  String toJson() => json.encode(toMap());
  factory User.fromJson(String source) =>
      User.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;
}

/// --- Example users for testing ---
final User user = User(
  id: '123',
  email: 'asnakemengesha79@gmail.com',
  name: 'Thyon',
  profileImage: 'assets/images/image.png',
);

final User userOne = User(
  id: '124',
  email: 'asnakemengesha80@gmail.com',
  name: 'Asnake',
  profileImage: 'assets/images/image.png',
);
