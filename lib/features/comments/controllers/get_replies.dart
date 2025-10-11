import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/comments/repository/comment_repository.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_replies.g.dart';

@riverpod
class GetReplies extends _$GetReplies {
  Future<List<Comments>> build() async {
    return [];
  }

  // get comments of a book

  int totalPages = 0;
  final commentRepository = locator<CommentRepository>();

  // fetch all the comments of a book
  Future<void> getCommentReplies({
    required String parentId,

    int page = 1,
    int limit = 10,
    bool isRefersh = false,
  }) async {
    state = const AsyncLoading();
    try {
      if (isRefersh || page == 1) {
        state = const AsyncLoading();
      }
      final result = await commentRepository.getBookReplies(
        parentId: parentId,
        page: page,
        limit: limit,
      );
      final comments = result['comments'] as List<Comments>;
      totalPages = result['totalPages'] as int;
      if (isRefersh || page == 1) {
        state = AsyncData(comments);
      } else {
        state = AsyncData([...(state.valueOrNull ?? []), ...comments]);
      }
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  // Add a single comment at the top
  Future<void> addReply({required Comments newComment}) async {
    try {
      final currentComments = state.valueOrNull ?? [];
      // Prepend the new comment at the top
      state = AsyncData([newComment, ...currentComments]);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
