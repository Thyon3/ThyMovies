import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApiConstants {
  static final baseUrl = "http://10.0.2.2:3000/api";
  static final authBaseUrl = "http://10.0.2.2:3000/api/auth";
  static final booksBaseUrl = "http://10.0.2.2:3000/api/book";
  static final Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static final token =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2OGUzOWY0ZjA4NDMyMGI2MTJkNDVjOTYiLCJpYXQiOjE3NTk4MzQ5MTEsImV4cCI6MTc2MDY5ODkxMX0.kT3bNpPzFz3iuoSVpVVxHEuzPUQekHtSWaufdbZ6xTQ';
}

final apiConstantsProvider = Provider<ApiConstants>((ref) {
  return ApiConstants();
});
