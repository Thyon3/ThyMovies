import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/features/auth/repositories/auth_repository.dart';
import 'package:responsive_online_shopping_uil/features/books/repository/book_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'toggle_book_like.g.dart';

@riverpod
class ToggleBookLike extends _$ToggleBookLike {
  final bookRepo = locator<BookRepository>();
  Future<BookLikeState> build() async {
    return BookLikeState(numberOfLikes: 0, isLikedByCurrentUser: false);
  }

  Future<void> toggleLike(String bookId) async {
    state = const AsyncLoading();
    try {
      final response = await bookRepo.toggleLike(bookId);

      state = AsyncData(
        BookLikeState(
          numberOfLikes: response['numberOfLikes'],
          isLikedByCurrentUser: response['isLikedByCurrentUser'],
        ),
      );
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}

class BookLikeState extends Equatable {
  const BookLikeState({
    required this.numberOfLikes,
    required this.isLikedByCurrentUser,
  });
  final int numberOfLikes;
  final bool isLikedByCurrentUser;

  @override
  // TODO: implement props
  List<Object?> get props => [numberOfLikes, isLikedByCurrentUser];
}
