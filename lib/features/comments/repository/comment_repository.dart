import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_online_shopping_uil/features/comments/services/comment_services.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';

class CommentRepository {
  final CommentServices _commentServices;
  CommentRepository(this._commentServices);

  // write comment

  Future<Comments> writeComment({
    required BuildContext context,
    required String bookId,
    required String content,
    String? parentId,
  }) async {
    try {
      final response = await _commentServices.writeComment(
        content: content,
        bookId: bookId,
        context: context,
        parentId: parentId,
      );
      final Comments comment = Comments.fromMap(response);
      return comment;
    } catch (error) {
      throw Exception('failed to post comment $error');
    }
  }

  // get replies of a comment

  Future<Map<String, dynamic>> getBookReplies({
    required String parentId,
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _commentServices.getReplies(
        parentId: parentId,
        page: page,
        limit: limit,
      );

      final rawComments = response['comments'] as List<dynamic> ?? <dynamic>[];
      final List<Comments> comments =
          rawComments
              .map(
                (comment) => Comments.fromMap(comment as Map<String, dynamic>),
              )
              .toList();
      final int currentPage = response['currentPage'] as int ?? page;
      final int totalComments =
          response['totalComments'] as int ?? comments.length;
      final int totalPages =
          response['totalPages'] as int ??
          (totalComments == 0 ? 1 : ((totalComments + limit - 1) ~/ limit));

      return {
        'comments': comments,
        'totalComments': totalComments,
        'totalPages': totalPages,
        'currentPage': currentPage,
      };
    } catch (error) {
      throw Exception('failed to load comments: bitch');
    }
  }

  // get all comments of a book
  Future<Map<String, dynamic>> getBookComments({
    required String bookId,

    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _commentServices.getBookComments(
        bookId: bookId,
        page: page,
        limit: limit,
      );

      final rawComments = response['comments'] as List<dynamic> ?? <dynamic>[];
      final List<Comments> comments =
          rawComments
              .map(
                (comment) => Comments.fromMap(comment as Map<String, dynamic>),
              )
              .toList();
      final int currentPage = response['currentPage'] as int ?? page;
      final int totalComments =
          response['totalComments'] as int ?? comments.length;
      final int totalPages =
          response['totalPages'] as int ??
          (totalComments == 0 ? 1 : ((totalComments + limit - 1) ~/ limit));

      return {
        'comments': comments,
        'totalComments': totalComments,
        'totalPages': totalPages,
        'currentPage': currentPage,
      };
    } catch (error) {
      throw Exception('failed to load comments: bitch');
    }
  }
}
