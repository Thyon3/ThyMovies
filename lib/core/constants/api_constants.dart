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
  static final profileBaseUrl = 'http://10.0.2.2:3000/api/user';

  static final followsBaseUrl = 'http://10.0.2.2:3000/api/';
  static final Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static final token =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2OGY3NTRjYzg0N2RiYzMyZDExMmJlZDkiLCJpYXQiOjE3NjEwMzk1OTgsImV4cCI6MTc2MTkwMzU5OH0.tes1_vti0sUPn7zYlCGbfAgQJrjkDBH7MexDH7sWvG8';
}

final apiConstantsProvider = Provider<ApiConstants>((ref) {
  return ApiConstants();
});
