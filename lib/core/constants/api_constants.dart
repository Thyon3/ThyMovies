import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApiConstants {
  static final baseUrl = "http://10.0.2.2:3000/api";
  static final authBaseUrl = "http://10.0.2.2:3000/api/auth";
  static final booksBaseUrl = "http://10.0.2.2:3000/api/book";
  static final commentsBaseUrl = "http://10.0.2.2:3000/api/comments";
  static final likeBaseUrl = "http://10.0.2.2:3000/api/book";
  static final currentUserId = '68d43714968475156971697e';
  static final commentLikeBaseUrl = 'http://10.0.2.2:3000/api/comments/comment';
  static final commentReplisBaseUrl =
      'http://10.0.2.2:3000/api/comments/comment';
  static final Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static final token =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2OGQ0MzcxNDk2ODQ3NTE1Njk3MTY5N2UiLCJpYXQiOjE3NjAyMDE5MDYsImV4cCI6MTc2MTA2NTkwNn0.I6JmeeX1ng0GrL5xJjA9BMcIqsznXBhkS7jL5B-5ieQ';
}

final apiConstantsProvider = Provider<ApiConstants>((ref) {
  return ApiConstants();
});
