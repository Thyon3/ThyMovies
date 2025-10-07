// import 'package:flutter/widgets.dart';
// import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
// import 'package:responsive_online_shopping_uil/features/books/repository/book_repository.dart';
// import 'package:responsive_online_shopping_uil/model/book.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'single_book.g.dart';

// @riverpod
// class SingleBook extends _$SingleBook {
//   Future<Book?> build() async {
//     return null;
//   }

//   final bookrepo = locator<BookRepository>();

//   Future<void> getBookById(String id) async {
//     state = const AsyncLoading();
//     try {
//       final book = bookrepo.getBookById(id);
//       state = AsyncData(book);
//     } catch (error, stackTrace) {
//       state = AsyncError(error, stackTrace);
//     }
//   }
// }
