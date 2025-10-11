import 'dart:convert';

import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_connect/http/src/response/client_response.dart';
import 'package:get/state_manager.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';

class CommentServices {
  //

  final errorHandler = locator<Utils>();
  int? _toInt(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    if (v is String) return int.tryParse(v);
    return null;
  }

  Future<Map<String, dynamic>> writeComment({
    required String content,
    required String bookId,
    required BuildContext context,
    String? parentId,
  }) async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.commentsBaseUrl;

    final uri = Uri.parse('$baseUrl/book/$bookId/comment');
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    final requestBody = jsonEncode({
      'content': content,
      if (parentId != null) 'parentId': parentId,
    });

    final response = await http.post(uri, headers: headers, body: requestBody);

    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid Json $error');
    }

    errorHandler.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {
        errorHandler.showSanckBar(context, 'comment posted!');
      },
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      print("comment posted successfully but i can't spell it unfortunately");
      Flushbar(
        message: 'Comment posted!',
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
        margin: EdgeInsets.all(MediaQuery.sizeOf(context).width * 0.1),
        icon: Icon(Icons.done),
        borderRadius: BorderRadius.circular(30),
      ).show(context);
      if (decoded is Map<String, dynamic>) return decoded;

      throw Exception('Unexpected response format');
    } else {
      final message =
          (decoded is Map && decoded['message'] != null)
              ? decoded['message'].toString()
              : response.body;
      Flushbar(
        message: 'failed to post coomment $message',
        icon: Icon(Icons.sms_failed),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
        margin: EdgeInsets.all(MediaQuery.sizeOf(context).width * 0.1),
        borderRadius: BorderRadius.circular(30),
      ).show(context);
      if (decoded is Map<String, dynamic>) return decoded;

      throw Exception(
        'Failed to post comment (${response.statusCode}): $message',
      );
    }
  }

  // get a specific comment replies

  Future<Map<String, dynamic>> getReplies({
    required String parentId,
    int limit = 10,
    int page = 1,
  }) async {
    final baseUrl = ApiConstants.commentReplisBaseUrl;
    final token = ApiConstants.token;
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null || token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    final uri = Uri.parse(
      '$baseUrl/$parentId/replies/?page=$page&limit=$limit',
    );
    // send the get request

    final response = await http.get(uri, headers: headers);

    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('INVALID JSON from the server: $error');
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      if (decoded is List) {
        final List<dynamic> comments = decoded;
        final totalComments = comments.length;
        final totalPages =
            (totalComments == 0)
                ? 1
                : ((totalComments + limit - 1) / limit).ceil();

        return {
          'comments': comments,
          'totalPages': totalPages,
          'totalComments': totalComments,
          'page': page,
        };
      }

      if (decoded is Map<String, dynamic>) {
        final dynamic mayBeComments =
            decoded['replies'] ?? decoded['data'] ?? [];
        final List<dynamic> comments =
            mayBeComments is List ? mayBeComments : [];
        final int currentPage = _toInt(decoded['page']) ?? page;
        final int totalComments =
            _toInt(decoded['totalReplies']) ?? comments.length;
        final int totalPages =
            _toInt(decoded['totalPages']) ??
            ((totalComments == 0)
                ? 1
                : ((totalComments + limit - 1) / limit).ceil());

        return {
          'comments': comments,
          'totalPages': totalPages,
          'currentPage': currentPage,
          'totalComments': totalComments,
        };
      }
      return {
        'comments': <dynamic>[],
        'toalPages': 0,
        'currentPage': page,
        'totalComments': 0,
      };
    } else {
      // Non-success status - try to extract message
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception(
        'Failed to load books (${response.statusCode}): $message',
      );
    }
  }

  // get bookcomments
  Future<Map<String, dynamic>> getBookComments({
    required String bookId,
    int limit = 10,
    int page = 1,
  }) async {
    final baseUrl = ApiConstants.commentsBaseUrl;
    final token = ApiConstants.token;
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null || token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    final uri = Uri.parse(
      '$baseUrl/book/$bookId/comment/?page=$page&limit=$limit',
    );
    // send the get request

    final response = await http.get(uri, headers: headers);

    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('INVALID JSON from the server: $error');
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      if (decoded is List) {
        final List<dynamic> comments = decoded;
        final totalComments = comments.length;
        final totalPages =
            (totalComments == 0)
                ? 1
                : ((totalComments + limit - 1) / limit).ceil();

        return {
          'comments': comments,
          'totalPages': totalPages,
          'totalComments': totalComments,
          'page': page,
        };
      }

      if (decoded is Map<String, dynamic>) {
        final dynamic mayBeComments =
            decoded['comments'] ?? decoded['data'] ?? [];
        final List<dynamic> comments =
            mayBeComments is List ? mayBeComments : [];
        final int currentPage = _toInt(decoded['page']) ?? page;
        final int totalComments =
            _toInt(decoded['totalComments']) ?? comments.length;
        final int totalPages =
            _toInt(decoded['totalPages']) ??
            ((totalComments == 0)
                ? 1
                : ((totalComments + limit - 1) / limit).ceil());

        return {
          'comments': comments,
          'totalPages': totalPages,
          'currentPage': currentPage,
          'totalComments': totalComments,
        };
      }
      return {
        'comments': <dynamic>[],
        'toalPages': 0,
        'currentPage': page,
        'totalComments': 0,
      };
    } else {
      // Non-success status - try to extract message
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception(
        'Failed to load books (${response.statusCode}): $message',
      );
    }
  }
}
