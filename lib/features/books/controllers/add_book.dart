import 'dart:io';

import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/books/repository/book_repository.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_book.g.dart';

@riverpod
class AddBook extends _$AddBook {
  @override
  Future<Book?> build() async => null;
  final bookRepository = locator<BookRepository>();

  Future<void> postBook({
    required BuildContext context,
    required String storyLine,
    required String title,
    required String category,
    required double rating,
    required File image,
  }) async {
    state = const AsyncValue.loading();
    try {
      final book = await bookRepository.postBook(
        context: context,
        storyLine: storyLine,
        category: category,
        rating: rating,
        title: title,
        image: image,
      );
      state = AsyncData(book);
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }
}
