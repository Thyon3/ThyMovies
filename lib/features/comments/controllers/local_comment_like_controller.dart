import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';

class LocalCommentLikeController extends StateNotifier<Comments> {
  LocalCommentLikeController({required Comments comment}) : super(comment);

  final String currentUserId = ApiConstants.currentUserId;

  Future<void> toggleLike() async {
    final oldLikes = List<String>.from(state.likes);
    final isAlreadyLiked = oldLikes.contains(currentUserId);

    // Optimistic update
    final updatedLikes =
        isAlreadyLiked
            ? oldLikes.where((id) => id != currentUserId).toList()
            : [...oldLikes, currentUserId];

    state = state.copyWith(
      likes: updatedLikes,
      isLikedByCurrentUser: !isAlreadyLiked,
    );

    final success = await toggleLikeOnServer(isLiking: !isAlreadyLiked);

    if (!success) {
      // Rollback
      state = state.copyWith(likes: oldLikes);
    }
  }

  Future<bool> toggleLikeOnServer({required bool isLiking}) async {
    try {
      final String commentId = state.id;
      final baseUrl = ApiConstants.commentLikeBaseUrl;
      final token = ApiConstants.token;

      final headers = {'Content-Type': 'application/json'};
      if (token != null && token.isNotEmpty) {
        headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
      }

      final uri = Uri.parse('$baseUrl/$commentId/like');
      final response = await http.post(uri, headers: headers);

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }
}

final localCommentLikeController = StateNotifierProvider.family<
  LocalCommentLikeController,
  Comments,
  Comments
>((ref, comment) {
  return LocalCommentLikeController(comment: comment);
});
