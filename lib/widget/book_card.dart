import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

import 'package:responsive_online_shopping_uil/features/books/controllers/local_book_like_controller.dart';

import 'package:responsive_online_shopping_uil/model/book.dart';

import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/utils/number_string.dart';
import 'package:responsive_online_shopping_uil/view/comments.dart';
import 'package:shimmer/shimmer.dart';

class BookCard extends ConsumerWidget {
  const BookCard({super.key, required this.book});
  final Book book;

  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;
    final screeenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;

    // local like controller with server update

    final localLikeState = ref.watch(localBookLikeControllerProvider(book));
    final localLikeStateToggler = ref.read(
      localBookLikeControllerProvider(book).notifier,
    );

    // final bookData =
    //     ref.watch(likesControllerProvider).containsKey(book.id)
    //         ? ref.watch(likesControllerProvider)[book.id]!
    //         : {'likesCount': book.likes ?? 0, 'isLiked': false};
    // final toggleLike = ref.read(likesControllerProvider.notifier);

    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: screenWidth * 0.06,
                backgroundImage: AssetImage("book.user.profileImage"),
              ),
              SizedBox(width: 15),
              Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                book.user.name,
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: screenWidth * 0.05,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Spacer(),
              Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                "${book.createdAt.difference(DateTime.now()).inHours.toString()}h",
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: screenWidth * 0.05,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: screeenHeight * 0.02),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: CachedNetworkImage(
              imageUrl: book.image,
              placeholder:
                  (context, url) => Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      height: screeenHeight * 0.4,

                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
              errorWidget:
                  (context, url, error) => Container(
                    height: screeenHeight * 0.4,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.error,
                      size: MediaQuery.sizeOf(context).width * 0.3,
                    ),
                  ),
              imageBuilder:
                  (context, imageProvider) => Image(
                    image: imageProvider,
                    fit:
                        BoxFit
                            .contain, // keeps original size like Image.network
                  ),
            ),
          ),
          SizedBox(height: screeenHeight * 0.01),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  localLikeStateToggler.toggleLike();
                },
                icon:
                    localLikeState.isLikedByCurrentUser
                        ? Icon(
                          Iconsax.heart5,
                          color: Colors.red,
                          size: screenWidth * 0.08,
                        )
                        : Icon(Iconsax.heart, size: screenWidth * 0.08),
              ),
              SizedBox(width: screenWidth * 0.04),
              IconButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => CommentsBottomSheet(bookId: book.id),
                  );
                },
                icon: Icon(Icons.comment_outlined, size: screenWidth * 0.08),
              ),

              SizedBox(width: screenWidth * 0.04),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.share, size: screenWidth * 0.08),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(left: 15),
            child: Text(
              '${NumberString.formatNumber(localLikeState.likes.length)} likes',
              style: appTextStyle.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          SizedBox(height: screeenHeight * 0.02),
          Text(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            book.id,
            style: GoogleFonts.lato(
              textStyle: TextStyle(
                fontSize: screenWidth * 0.06,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),

          SizedBox(height: screeenHeight * 0.002),
          Row(
            children: [
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.white),
            ],
          ),
          SizedBox(height: screeenHeight * 0.002),
          ReadMoreText(
            book.storyLine,
            trimLines: 3, // Show 3 lines before truncating
            colorClickableText: Theme.of(context).primaryColor,
            trimMode: TrimMode.Line,
            trimCollapsedText: 'Show more',
            trimExpandedText: 'Show less',
            style: GoogleFonts.lato(textStyle: TextStyle(fontSize: 18)),
            moreStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
            lessStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog();
                },
              );
            },
            child:
                false
                    ? Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      '${book.likes.toString()} comments...',
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(
                          fontSize: screenWidth * 0.036,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                    : Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      'no comments yet',
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(
                          fontSize: screenWidth * 0.036,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
          ),
        ],
      ),
    );
  }
}
