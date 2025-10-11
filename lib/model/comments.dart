import 'dart:convert';
import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class Comments extends Equatable {
  final String id;
  final List<String> likes;
  final String content;
  final User user;
  final String book;
  final String? parentId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isLikedByCurrentUser;
  bool? showReplies;

  /// ✅ Replies (can be null or a list of Comments)
  final List<Comments>? replies;

  Comments({
    this.showReplies = false,
    required this.id,
    required this.likes,
    required this.content,
    required this.user,
    required this.book,
    this.parentId,
    this.createdAt,
    this.updatedAt,
    this.isLikedByCurrentUser = false,
    this.replies,
  });

  @override
  List<Object?> get props => [
    id,
    likes,
    content,
    user,
    book,
    parentId,
    createdAt,
    updatedAt,
    isLikedByCurrentUser,
    replies,
  ];

  // copyWith
  Comments copyWith({
    String? id,
    List<String>? likes,
    String? content,
    User? user,
    String? book,
    String? parentId,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isLikedByCurrentUser,
    List<Comments>? replies,
  }) {
    return Comments(
      id: id ?? this.id,
      likes: likes ?? this.likes,
      content: content ?? this.content,
      user: user ?? this.user,
      book: book ?? this.book,
      parentId: parentId ?? this.parentId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isLikedByCurrentUser: isLikedByCurrentUser ?? this.isLikedByCurrentUser,
      replies: replies ?? this.replies,
    );
  }

  /// Convert a Comment to a Map
  Map<String, dynamic> toMap() {
    return {
      '_id': id,
      'likes': likes,
      'content': content,
      'user': user.toMap(),
      'book': book,
      'parentId': parentId,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isLikedByCurrentUser': isLikedByCurrentUser,

      // ✅ Replies
      'replies': replies?.map((r) => r.toMap()).toList(),
    };
  }

  /// Create a Comment from a Map
  factory Comments.fromMap(Map<String, dynamic> map) {
    final likesData = map['likes'];
    List<String> parsedLikes = [];

    if (likesData is List) {
      parsedLikes = likesData.map((e) => e.toString()).toList();
    }

    // ✅ Parse replies if present
    List<Comments>? parsedReplies;
    if (map['replies'] is List) {
      parsedReplies =
          (map['replies'] as List)
              .map((e) => Comments.fromMap(e as Map<String, dynamic>))
              .toList();
    }

    return Comments(
      id: map['_id'].toString(),
      likes: parsedLikes,
      content: map['content'] ?? '',
      user:
          map['user'] != null
              ? User.fromMap(map['user'] as Map<String, dynamic>)
              : User.empty(),
      book: map['book'].toString(),
      parentId: map['parentId']?.toString(),
      createdAt:
          map['createdAt'] != null
              ? DateTime.tryParse(map['createdAt']) ?? DateTime.now()
              : null,
      updatedAt:
          map['updatedAt'] != null
              ? DateTime.tryParse(map['updatedAt']) ?? DateTime.now()
              : null,
      isLikedByCurrentUser: parsedLikes.contains(ApiConstants.currentUserId),
      replies: parsedReplies,
    );
  }

  /// Convert to JSON
  String toJson() => json.encode(toMap());

  /// Create from JSON
  factory Comments.fromJson(String source) =>
      Comments.fromMap(json.decode(source) as Map<String, dynamic>);
}
