import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get_connect/http/src/response/client_response.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class LocalBookLikeController extends StateNotifier<Book> {
  LocalBookLikeController({required Book book}) : super(book);

  final String currentUserId = '68d43714968475156971697e';

  // toggle like and update state optimistically

  void toggleLike() {
    // is already liked
    bool isAlreadyLiked = state.likes.contains(currentUserId);

    final updatedLikes =
        isAlreadyLiked
            ? state.likes.where((id) => id != currentUserId).toList()
            : [...state.likes, currentUserId];
    state = state.copyWith(
      likes: updatedLikes,
      isLikedByCurrentUser: !isAlreadyLiked,
    );

    // update the likes on the server
    toggleLikeOnServer(isLiking: !isAlreadyLiked);
  }

  Future<void> toggleLikeOnServer({required bool isLiking}) async {
    try {
      final String bookId = state.id;
      final baseUrl = ApiConstants.likeBaseUrl;
      final token = ApiConstants.token;

      final headers = <String, String>{'Content-Type': 'application/json'};

      if (token != null && token.isNotEmpty) {
        headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
      }

      final uri = Uri.parse('$baseUrl/$bookId/like');
      final response = await http.post(uri, headers: headers);
      dynamic decoded;

      if (response.statusCode == 200 || response.statusCode == 201) {
        decoded = jsonDecode(response.body);
      } else {
        final rollbackLikes =
            isLiking
                ? state.likes.where((id) => id != currentUserId).toList()
                : [...state.likes, currentUserId];
        state = state.copyWith(likes: rollbackLikes);
      }
    } catch (error) {
      final rollbackLikes =
          isLiking
              ? state.likes.where((id) => id != currentUserId).toList()
              : [...state.likes, currentUserId];
      state = state.copyWith(likes: rollbackLikes);
    }
  }
}

final localBookLikeControllerProvider =
    StateNotifierProvider.family<LocalBookLikeController, Book, Book>((
      ref,
      book,
    ) {
      return LocalBookLikeController(book: book);
    });
