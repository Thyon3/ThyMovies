import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/books/repository/book_repository.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_book.g.dart';

@riverpod
class UserBook extends _$UserBook {
  @override
  FutureOr<List<Book>> build() async {
    return []; //return empty list for no recomendations
  }

  int totalPages = 0;
  final bookRepo = locator<BookRepository>();
  // get user book recomendations
  Future<void> getUserBookRecomedations({
    int page = 1,
    int limit = 10,
    bool isRefresh = false,
  }) async {
    if (isRefresh || page == 1) {
      state = const AsyncLoading();
    }
    try {
      final result = await bookRepo.getUserRecomedations(
        page: page,
        limit: limit,
      );
      List<Book> books = result['books'] as List<Book> ?? [];
      totalPages = result['totalPages'] as int;
      if (isRefresh || page == 1) {
        state = AsyncData(books);
      } else {
        // append the added list if it is not refreshing
        state = AsyncData([...(state.valueOrNull ?? []), ...books]);
      }
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }
}
