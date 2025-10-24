import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';

class FollowsServices {
  FollowsServices();
  final errorHandler = locator<Utils>();

  // Toggle follower
  Future<Map<String, dynamic>> toggleFollower({
    required String userId,
    required BuildContext context,
  }) async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.followsBaseUrl;

    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }

    final uri = Uri.parse('$baseUrl/follow/user/$userId');

    try {
      final response = await http.post(uri, headers: headers);
      dynamic decoded;

      try {
        decoded = jsonDecode(response.body);
      } catch (error) {
        debugPrint('Invalid JSON: ${response.body}');
        throw Exception('Invalid JSON from the server');
      }

      debugPrint('Toggle Follower Response: $decoded');

      if (response.statusCode == 200 || response.statusCode == 201) {
        errorHandler.httpErorHandler(
          context: context,
          httpResponse: response,
          onSuccess: () {},
        );
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
        throw Exception('Unexpected response format: $decoded');
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        throw Exception('Authentication error: Invalid or expired token');
      } else {
        String message =
            decoded is Map && decoded['message'] != null
                ? decoded['message'].toString()
                : response.body;
        throw Exception(
          'Failed to toggle follow (${response.statusCode}): $message',
        );
      }
    } catch (error) {
      debugPrint('Toggle Follower Error: $error');
      rethrow;
    }
  }

  // Get followers
  Future<Map<String, dynamic>> getFollowers() async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.followsBaseUrl;

    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }

    final uri = Uri.parse('$baseUrl/followers/user/');

    try {
      final response = await http.get(uri, headers: headers);
      dynamic decoded;

      try {
        decoded = jsonDecode(response.body);
      } catch (error) {
        debugPrint('Invalid JSON: ${response.body}');
        throw Exception('Invalid JSON from the server');
      }

      debugPrint('Get Followers Response: $decoded');

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
        throw Exception('Unexpected response format: $decoded');
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        throw Exception('Authentication error: Invalid or expired token');
      } else {
        String message =
            decoded is Map && decoded['message'] != null
                ? decoded['message'].toString()
                : response.body;
        throw Exception(
          'Failed to load followers (${response.statusCode}): $message',
        );
      }
    } catch (error) {
      debugPrint('Get Followers Error: $error');
      rethrow;
    }
  }

  // Get following
  Future<Map<String, dynamic>> getFollowing() async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.followsBaseUrl;

    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }

    final uri = Uri.parse('$baseUrl/following/user');

    try {
      final response = await http.get(uri, headers: headers);
      dynamic decoded;

      try {
        decoded = jsonDecode(response.body);
      } catch (error) {
        debugPrint('Invalid JSON: ${response.body}');
        throw Exception('Invalid JSON from the server');
      }

      debugPrint('Get Following Response: $decoded');

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
        throw Exception('Unexpected response format: $decoded');
      } else if (response.statusCode == 401 || response.statusCode == 403) {
        throw Exception('Authentication error: Invalid or expired token');
      } else {
        String message =
            decoded is Map && decoded['message'] != null
                ? decoded['message'].toString()
                : response.body;
        throw Exception(
          'Failed to load following (${response.statusCode}): $message',
        );
      }
    } catch (error) {
      debugPrint('Get Following Error: $error');
      rethrow;
    }
  }
}
