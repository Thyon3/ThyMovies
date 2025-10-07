// lib/features/books/repository/book_repository.dart

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:responsive_online_shopping_uil/features/books/services/book_services.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';

class BookRepository {
  final BookServices _bookServices;

  BookRepository(this._bookServices);

  // post a book

  Future<Book> postBook({
    required BuildContext context,
    required String storyLine,
    required String category,
    required double rating,
    required String title,
    required File image,
  }) async {
    try {
      final response = await _bookServices.postBook(
        context: context,
        storyLine: storyLine,
        category: category,
        rating: rating,
        title: title,
        image: image,
      );
      final Book book = Book.fromMap(response as Map<String, String>);
      return book;
    } catch (error) {
      throw Exception('failed to post book$error');
    }
  }

  Future<Map<String, dynamic>> toggleLike(String bookId) async {
    try {
      final response = await _bookServices.toggleLikes(bookId);
      return response;
    } catch (error) {
      throw Exception('could not like post $error');
    }
  }

  Future<Map<String, dynamic>> getAllBooks({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _bookServices.getAllBooks(
        limit: limit,
        page: page,
      );

      final rawBooks = response['books'] as List<dynamic>? ?? <dynamic>[];
      final List<Book> books =
          rawBooks.map((e) => Book.fromMap(e as Map<String, dynamic>)).toList();

      final int currentPage = response['currentPage'] as int? ?? page;
      final int totalBooks = response['totalBooks'] as int? ?? books.length;
      final int totalPages =
          response['totalPages'] as int? ??
          (totalBooks == 0 ? 1 : ((totalBooks + limit - 1) ~/ limit));

      return {
        'books': books,
        'currentPage': currentPage,
        'totalBooks': totalBooks,
        'totalPages': totalPages,
      };
    } catch (error) {
      // Bubble up a useful exception
      throw Exception('getAllBooks failed: $error');
    }
  }

  // get book by id

  Future<Book> getBookById(String id) async {
    try {
      final response = await _bookServices.getBookById(id);
      final Book book = Book.fromMap(response);
      return book;
    } catch (error) {
      throw Exception('failed to load the book $error');
    }
  }

  // get users recomedation
  Future<Map<String, dynamic>> getUserRecomedations({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      final response = await _bookServices.getUserRecomedations(
        limit: limit,
        page: page,
      );

      final rawBooks = response['books'] as List<dynamic>? ?? <dynamic>[];
      final List<Book> books =
          rawBooks.map((e) => Book.fromMap(e as Map<String, dynamic>)).toList();

      final int currentPage = response['currentPage'] as int? ?? page;
      final int totalBooks = response['totalBooks'] as int? ?? books.length;
      final int totalPages =
          response['totalPages'] as int? ??
          (totalBooks == 0 ? 1 : ((totalBooks + limit - 1) ~/ limit));

      return {
        'books': books,
        'currentPage': currentPage,
        'totalBooks': totalBooks,
        'totalPages': totalPages,
      };
    } catch (error) {
      // Bubble up a useful exception
      throw Exception('Your books failed: $error');
    }
  }
}
