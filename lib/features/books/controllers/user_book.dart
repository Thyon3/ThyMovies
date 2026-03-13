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
    // Fetch posts automatically on initialization
    final result = await locator<BookRepository>().getUserRecomedations(
      page: 1,
      limit: 10,
    );
    totalPages = result['totalPages'] as int? ?? 0;
    return (result['books'] as List<dynamic>?)?.cast<Book>() ?? [];
  }

  int totalPages = 0;
  int _currentPage = 1;
  final bookRepo = locator<BookRepository>();

  // Getter to check if more data is available
  bool get hasMore => _currentPage < totalPages;

  // Get user book recommendations
  Future<void> getUserBookRecomedations({
    int page = 1,
    int limit = 10,
    bool isRefresh = false,
  }) async {
    if (isRefresh || page == 1) {
      _currentPage = 1; // Reset page on refresh
      state = const AsyncLoading();
    }
    try {
      final result = await bookRepo.getUserRecomedations(
        page: page,
        limit: limit,
      );
      List<Book> books =
          (result['books'] as List<dynamic>?)?.cast<Book>() ?? [];
      totalPages = result['totalPages'] as int? ?? 0;
      if (isRefresh || page == 1) {
        state = AsyncData(books);
      } else {
        // Append the added list if not refreshing
        state = AsyncData([...(state.valueOrNull ?? []), ...books]);
      }
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }

  // Load more for pagination
  Future<void> loadMore() async {
    if (hasMore && !state.isLoading) {
      _currentPage++;
      await getUserBookRecomedations(page: _currentPage);
    }
  }
}
