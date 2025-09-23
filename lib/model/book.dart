import 'package:equatable/equatable.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class Book extends Equatable {
  const Book({
    required this.storyLine,
    required this.rating,
    required this.category,
    required this.image,
    required this.user,
    required this.title,
    required this.createdAt,
    // required this.comments,
  });
  final String storyLine;
  // final List<Comments> comments;
  final double rating;
  final String category;
  final String image;
  final User user;
  final String title;
  final DateTime createdAt;

  @override
  List<Object?> get props => [image, user, category, storyLine, rating];
}

List<Book> books = [
  Book(
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
  Book(
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine:
        'a story of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriendstory of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image copy.png',
    user: user,
  ),
];
List<Book> userPosts = [
  Book(
    createdAt: DateTime.now(),
    title: 'Schilndres lsit',

    storyLine: 'a story of a man who is very brave enought to get a girlfriend',
    rating: 9.0,
    category: 'Crime',
    image: 'assets/images/image.png',
    user: user,
  ),
];
