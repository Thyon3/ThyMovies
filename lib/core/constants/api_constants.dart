import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApiConstants {
  static final baseUrl = "http://10.0.2.2:3000/api";
  static final Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
}

final apiConstantsProvider = Provider<ApiConstants>((ref) {
  return ApiConstants();
});
