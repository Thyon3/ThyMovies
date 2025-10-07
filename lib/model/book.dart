import 'dart:convert';
import 'package:equatable/equatable.dart';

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
    this.likes = 0,
    this.isLikedByCurrentUser = false,

    // this.comments = const [],
  });

  final String id; // <-- New field for book id
  final String storyLine;
  final double rating;
  final String category;
  final String image;
  final User user;
  final String title;
  final DateTime createdAt;
  // final List<Comments> comments;
  final int likes;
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
  ];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      '_id': id, // backend uses "_id"
      'storyLine': storyLine,
      'rating': rating,
      'category': category,
      'image': image,
      'user': user.toMap(),
      'title': title,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['_id']?.toString() ?? '',
      storyLine: map['storyLine']?.toString() ?? '',
      rating: _toDouble(map['rating']),
      category: map['category']?.toString() ?? '',
      image: map['image']?.toString() ?? '',
      user: User.fromMap(map['user'] as Map<String, dynamic>),
      title: map['title']?.toString() ?? '',
      createdAt: _parseDate(map['createdAt']),
    );
  }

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
}

List<Book> books = [
  Book(
    id: 'firstid',

    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    id: 'firstid',
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    id: 'firstid',
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    id: 'firstid',
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    id: 'firstid',
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    id: 'firstid',
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
];
List<Book> userPosts = [
  Book(
    id: 'firstid',
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine: 'a story of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image.png',
    user: user,
  ),
];
