import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/utils/number_string.dart';
import 'package:responsive_online_shopping_uil/view/comments.dart';

class BookCard extends ConsumerWidget {
  const BookCard({super.key, required this.book});
  final Book book;
  Widget build(BuildContext context, WidgetRef ref) {
    final screeenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;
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
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              book.image,
              fit: BoxFit.cover,
              // width: double.infinity,
              height: screeenHeight * 0.3,
            ),
          ),
          SizedBox(height: screeenHeight * 0.01),
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Iconsax.heart, size: screenWidth * 0.08),
              ),
              SizedBox(width: screenWidth * 0.04),
              IconButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => CommentsBottomSheet(comments: comments),
                  );
                },
                icon: Icon(Icons.comment_outlined, size: screenWidth * 0.08),
              ),
              books.isNotEmpty
                  ? Text(
                    NumberString.formatNumber(14990),
                    style: appTextStyle.copyWith(
                      fontSize: screenWidth * 0.05,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                  : SizedBox(width: 0),
              SizedBox(width: screenWidth * 0.04),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.share, size: screenWidth * 0.08),
              ),
            ],
          ),
          SizedBox(height: screeenHeight * 0.02),
          Text(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            book.title,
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
                books.isNotEmpty
                    ? Text(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      '${books.length.toString()} comments...',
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
