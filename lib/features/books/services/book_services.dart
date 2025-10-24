// lib/features/books/services/book_services.dart
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart';
import 'package:responsive_online_shopping_uil/common/application/cache_helper.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/core/utils/utils.dart';

class BookServices {
  final CacheHelper _cacheHelper;
  final errorHandler = locator<Utils>();

  // Initialize cacheHelper once
  BookServices([CacheHelper? cacheHelper])
    : _cacheHelper = cacheHelper ?? CacheHelper(const FlutterSecureStorage());

  int? _toInt(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v);
    return null;
  }

  // post book
  Future<Map<String, dynamic>> postBook({
    required BuildContext context,
    required String storyLine,
    required String category,
    required double rating,
    required String title,
    required File image,
  }) async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.booksBaseUrl;
    final uri = Uri.parse(baseUrl);

    // prepare multipart request
    var request = http.MultipartRequest('POST', uri);
    // add headers
    request.headers.addAll({
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });
    // add text field to the request
    request.fields['title'] = title;
    request.fields['storyLine'] = storyLine;
    request.fields['rating'] = rating.toString();
    request.fields['category'] = category;
    // add image file
    final mimeType = lookupMimeType(image.path) ?? 'image/jpeg';
    final imageStream = http.ByteStream(image.openRead());
    final imageLength = await image.length();

    var multipartFile = http.MultipartFile(
      'image', // must match backend field name: req.file
      imageStream,
      imageLength,
      filename: basename(image.path),
      contentType: MediaType.parse(mimeType),
    );
    request.files.add(multipartFile);

    final response = await http.Response.fromStream(await request.send());

    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid json $error');
    }
    errorHandler.httpErorHandler(
      context: context,
      httpResponse: response,
      onSuccess: () {
        errorHandler.showSanckBar(context, 'you have posted your book ');
      },
    );

    if (response.statusCode == 201) {
      if (decoded is Map<String, String>) {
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
        'Failed to Upload post (${response.statusCode}): $message',
      );
    }
  }

  // like and dislike posts

  Future<Map<String, dynamic>> toggleLikes(String bookId) async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.booksBaseUrl;
    final uri = Uri.parse('$baseUrl/$bookId');
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    final response = await http.post(uri, headers: headers);
    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('could not like post$error');
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      // if the correct map is returned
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
      throw Exception('Failed to the book (${response.statusCode}): $message');
    }
  }

  Future<Map<String, dynamic>> getBookById(String id) async {
    final token = ApiConstants.token;
    final baseUrl = ApiConstants.booksBaseUrl;

    final uri = Uri.parse('$baseUrl/$id');
    final headers = <String, String>{'Content-Type': 'application/json'};

    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    final response = await http.get(uri, headers: headers);

    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('Invalid json $error');
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      // if the correct map is returned
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return {};
    } else {
      // Non-success status - try to extract message-
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'].toString();
      } else {
        message = response.body;
      }
      throw Exception('Failed to the book (${response.statusCode}): $message');
    }
  }

  Future<Map<String, dynamic>> getAllBooks({
    int limit = 10,
    int page = 1,
  }) async {
    final token = ApiConstants.token;

    final baseUrl = ApiConstants.booksBaseUrl;
    final uri = Uri.parse('$baseUrl/?page=$page&limit=$limit');

    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }

    final response = await http.get(uri, headers: headers);

    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (e) {
      throw Exception(
        'Invalid JSON from server (${response.statusCode}): ${response.body}',
      );
    }

    if (response.statusCode == 200 || response.statusCode == 201) {
      if (decoded is List) {
        final List<dynamic> booksList = decoded;
        final totalBooks = booksList.length;
        final totalPages =
            (totalBooks == 0) ? 1 : ((totalBooks + limit - 1) / limit).ceil();

        return {
          'books': booksList,
          'currentPage': page,
          'totalBooks': totalBooks,
          'totalPages': totalPages,
        };
      }

      if (decoded is Map<String, dynamic>) {
        final dynamic maybeBooks = decoded['books'] ?? decoded['data'] ?? [];
        final List<dynamic> booksList = maybeBooks is List ? maybeBooks : [];

        final int currentPage = _toInt(decoded['currentPage']) ?? page;
        final int totalBooks =
            _toInt(decoded['totalBooks']) ?? booksList.length;
        final int totalPages =
            _toInt(decoded['totalPages']) ??
            ((totalBooks == 0) ? 1 : ((totalBooks + limit - 1) / limit).ceil());

        return {
          'books': booksList,
          'currentPage': currentPage,
          'totalBooks': totalBooks,
          'totalPages': totalPages,
        };
      }

      // Unknown shape -> return empty fallback
      return {
        'books': <dynamic>[],
        'currentPage': page,
        'totalBooks': 0,
        'totalPages': 0,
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

  // get user's recomendation books
  Future<Map<String, dynamic>> getUserRecomedations({
    int limit = 10,
    int page = 1,
  }) async {
    final token = ApiConstants.token;
    final booksUrl = ApiConstants.booksBaseUrl;
    final headers = <String, String>{'Content-Type': 'application/json'};

    final uri = Uri.parse('$booksUrl/user?limit=$limit&&page=$page');

    if (token != null || token.isNotEmpty) {
      headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
    }
    // send the get request
    final response = await http.get(uri, headers: headers);
    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (error) {
      throw Exception('error decoding json ${(response.body)}');
    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      // check whether decoded is either a list or a map
      if (decoded is List) {
        List<dynamic> books = decoded;
        final totalBooks = books.length;
        final totalPages =
            (totalBooks == 0) ? 1 : ((totalBooks + limit - 1) / limit).ceil();
        return {
          'books': books,
          'totalBooks': totalBooks,
          'totalPages': totalPages,
          'currentPage': page,
        };
      }
      if (decoded is Map<String, dynamic>) {
        dynamic mayBeBooks = decoded['books'] ?? decoded['data'];
        List<dynamic> books = mayBeBooks is List ? mayBeBooks : [];
        int totalBooks = _toInt(decoded['totalBooks']) ?? books.length;
        final int totalPages =
            _toInt(decoded['totalPages']) ??
            ((totalBooks == 0) ? 1 : ((totalBooks + limit - 1) / limit).ceil());
        final int currentPage = _toInt(decoded['currentPage']) ?? page;

        return {
          'books': books,
          'totalBooks': totalBooks,
          'totalPages': totalPages,
          'currentPage': currentPage,
        };
      }
    } else {
      String message;
      if (decoded is Map && decoded['message'] != null) {
        message = decoded['message'];
      } else {
        message = response.body;
      }
      throw Exception('Failed to load books ${response.statusCode}: $message');
    }
    return {'books': [], 'totalBooks': 0, 'totalPages': 0, 'currentPage': page};
  }
}
