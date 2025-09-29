import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApiConstants {
  static final baseUrl = "http://10.0.2.2:3000/api";
  static final authBaseUrl = "http://10.0.2.2:3000/api/auth";
  static final booksBaseUrl = "http://10.0.2.2:3000/api/book";
  static final Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static final token =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2OGQyOGU3ZDU4MmJlMmE4NzM5YjljZTUiLCJpYXQiOjE3NTg2Mjk2MDUsImV4cCI6MTc1OTQ5MzYwNX0.NdoQ51es30ZddmyWkPgkxJc8ajyH27l6xjQAGvgcCUE';
}

final apiConstantsProvider = Provider<ApiConstants>((ref) {
  return ApiConstants();
});
