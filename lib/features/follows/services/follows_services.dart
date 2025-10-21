import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';

class FollowsServices {
  FollowsServices();
  final errorHadler = locator<Utils>();

  // toggel follower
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

    // send the request

    final response = await http.post(uri, headers: headers);
    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid json from teh server');
    }
    errorHadler.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {},
    );

    //
    if (response.statusCode == 200 || response.statusCode == 201) {
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return {};
    } else {
      // Non-success status - try to extract message
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception(
        'Failed to toggle follow (${response.statusCode}): $message',
      );
    }
  }

  // get followers
  Future<Map<String, dynamic>> getFollowers({
    required String userId,
    required BuildContext context,
  }) async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.followsBaseUrl;

    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }

    final uri = Uri.parse('$baseUrl/followers/user/$userId');

    // send the request

    final response = await http.get(uri, headers: headers);
    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid json from teh server');
    }
    errorHadler.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {},
    );

    //
    if (response.statusCode == 200 || response.statusCode == 201) {
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return {};
    } else {
      // Non-success status - try to extract message
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception(
        'Failed to load follwers (${response.statusCode}): $message',
      );
    }
  }

  //get your following users
  Future<Map<String, dynamic>> getFollowing({
    required String userId,
    required BuildContext context,
  }) async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.followsBaseUrl;

    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }

    final uri = Uri.parse('$baseUrl/following/user/$userId');

    // send the request

    final response = await http.get(uri, headers: headers);
    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid json from teh server');
    }
    errorHadler.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {},
    );

    //
    if (response.statusCode == 200 || response.statusCode == 201) {
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return {};
    } else {
      // Non-success status - try to extract message
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception(
        'Failed to Load users (${response.statusCode}): $message',
      );
    }
  }
}
