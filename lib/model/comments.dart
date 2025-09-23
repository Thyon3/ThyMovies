import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class Comments extends Equatable {
  Comments({
    required this.likes,
    required this.user,
    required this.comment,
    required this.book,
    this.replies,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
  final int likes;
  final DateTime createdAt;
  final List<Comments>? replies;
  final String comment;
  final User user;
  final Book book;
  @override
  List<Object?> get props => [replies, likes, comment, user, book];
}

List<Comments> comments = [
  Comments(
    likes: 90,
    user: user,
    comment: 'this is the comment',
    book: books.first,
  ),
  Comments(
    likes: 90,
    user: user,
    comment: 'this is the comment for the second commment for the firt bok',
    book: books.first,
  ),
  Comments(
    likes: 90,
    user: user,
    comment:
        'this is the first comment for the second bookand once in a while i am getting this favor so it is not like my entire thing but sometimes it si not as familiar as the other things you know it is not the thing i want to to do so i will call it even now for now just go off fu',
    book: books[2],
  ),
  Comments(
    likes: 90,
    user: user,
    comment: 'this is the second comment for the second book ',
    book: books[2],
  ),
  Comments(
    likes: 90,
    user: user,
    comment: 'this is the first comment for the third bok',
    book: books[3],
  ),
  Comments(
    likes: 90,
    user: user,
    comment: 'this is the second comment for the third book ',
    book: books[3],
  ),
];
