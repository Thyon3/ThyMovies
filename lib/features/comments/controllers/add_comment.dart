import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/comments/repository/comment_repository.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_comment.g.dart';

@riverpod
class AddComment extends _$AddComment {
  Future<Comments?> build() async {
    return null;
  }

  final commentRepo = locator<CommentRepository>();

  Future<void> writeComment({
    required BuildContext context,
    required String content,
    required String bookId,
    String? parentId,
  }) async {
    state = const AsyncLoading();
    try {
      final response = await commentRepo.writeComment(
        context: context,
        bookId: bookId,
        content: content,
        parentId: parentId,
      );
      state = AsyncData(response);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}
