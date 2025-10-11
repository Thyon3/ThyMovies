// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class Book extends Equatable {
  const Book({
    required this.id,
    required this.storyLine,
    required this.rating,
    required this.category,
    required this.image,
    required this.user,
    required this.title,
    required this.createdAt,
    this.likes = const [],
    this.isLikedByCurrentUser = false,
  });

  final String id;
  final String storyLine;
  final double rating;
  final String category;
  final String image;
  final User user;
  final String title;
  final DateTime createdAt;
  final List<String> likes;

  final bool isLikedByCurrentUser;

  @override
  List<Object?> get props => [
    id,
    title,
    image,
    user,
    category,
    storyLine,
    rating,
    createdAt,
    likes,
    isLikedByCurrentUser,
  ];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      '_id': id,
      'storyLine': storyLine,
      'rating': rating,
      'category': category,
      'image': image,
      'user': user.toMap(),
      'title': title,
      'createdAt': createdAt.toIso8601String(),
      'likes': likes,
      'isLikedByCurrentUser': isLikedByCurrentUser,
    };
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    final likesData = map['likes'];
    List<String> parsedLikes = [];

    if (likesData is List) {
      parsedLikes = likesData.map((e) => e.toString()).toList();
    }

    return Book(
      id: map['_id']?.toString() ?? '',
      storyLine: map['storyLine']?.toString() ?? '',
      rating: _toDouble(map['rating']),
      category: map['category']?.toString() ?? '',
      image: map['image']?.toString() ?? '',
      user: User.fromMap(map['user'] as Map<String, dynamic>),
      title: map['title']?.toString() ?? '',
      createdAt: _parseDate(map['createdAt']),
      likes: parsedLikes,
      isLikedByCurrentUser: parsedLikes.contains(ApiConstants.currentUserId),
    );
  }

  factory Book.empty() => Book(
    id: '',
    storyLine: '',
    rating: 0.0,
    category: '',
    image: '',
    user: User.empty(),
    title: '',
    createdAt: DateTime.now(),
    likes: const [],
    isLikedByCurrentUser: false,
  );

  String toJson() => json.encode(toMap());

  factory Book.fromJson(String source) =>
      Book.fromMap(json.decode(source) as Map<String, dynamic>);

  static double _toDouble(dynamic v) {
    if (v == null) return 0.0;
    if (v is double) return v;
    if (v is int) return v.toDouble();
    if (v is String) return double.tryParse(v) ?? 0.0;
    return 0.0;
  }

  static DateTime _parseDate(dynamic v) {
    if (v == null) return DateTime.now();
    if (v is int) {
      return DateTime.fromMillisecondsSinceEpoch(v);
    }
    if (v is String) {
      return DateTime.tryParse(v) ?? DateTime.now();
    }
    return DateTime.now();
  }

  int get likeCount => likes.length;

  bool isLikedBy(String userId) => likes.contains(userId);

  Book copyWith({
    String? id,
    String? storyLine,
    double? rating,
    String? category,
    String? image,
    User? user,
    String? title,
    DateTime? createdAt,
    List<String>? likes,
    bool? isLikedByCurrentUser,
  }) {
    return Book(
      id: id ?? this.id,
      storyLine: storyLine ?? this.storyLine,
      rating: rating ?? this.rating,
      category: category ?? this.category,
      image: image ?? this.image,
      user: user ?? this.user,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      likes: likes ?? this.likes,
      isLikedByCurrentUser: isLikedByCurrentUser ?? this.isLikedByCurrentUser,
    );
  }
}
