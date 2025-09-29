// lib/features/books/controllers/book_provider.dart
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/books/repository/book_repository.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'book_provider.g.dart';

@riverpod
class BookProvider extends _$BookProvider {
  Future<List<Book>> build() async {
    // start with an empty list (UI will call getAllBooks)
    return [];
  }

  int totalPages = 0;
  final bookRepository = locator<BookRepository>();

  // fetch all books with pagination
  Future<void> getAllBooks({
    int page = 1,
    int limit = 10,
    bool isRefresh = false,
  }) async {
    // if refreshing page 1, show loading; otherwise keep current list
    if (isRefresh || page == 1) {
      state = const AsyncLoading();
    }

    try {
      final result = await bookRepository.getAllBooks(page: page, limit: limit);
      final books = result['books'] as List<Book>;
      totalPages = result['totalPages'] as int;

      // replace list on refresh / first page; otherwise append
      if (isRefresh || page == 1) {
        state = AsyncData(books);
      } else {
        state = AsyncData([...(state.valueOrNull ?? []), ...books]);
      }
    } catch (error, stack) {
      state = AsyncError(error, stack);
    }
  }
}
