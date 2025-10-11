import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class CommentView extends StatelessWidget {
  const CommentView({super.key, required this.comment});
  final Comments comment;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;
    return Container(
      child: Row(
        children: [
          CircleAvatar(
            radius: screenHeight * 0.01,
            backgroundImage: AssetImage("comment.user.profileImage"),
          ),
          Column(
            children: [
              Text(
                comment.user!.name,
                style: appTextStyle.copyWith(
                  color:
                      isDark
                          ? Colors.white.withAlpha(100)
                          : Colors.black.withAlpha(100),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              ReadMoreText(
                comment.content,
                trimLines: 2, // Show 3 lines before truncating
                colorClickableText: Theme.of(context).primaryColor,
                trimMode: TrimMode.Line,
                trimCollapsedText: '...',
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
              // show when the comment was posted
              Row(
                children: [
                  Text('1h'),
                  TextButton(onPressed: () {}, child: Text('reply')),
                ],
              ),
            ],
          ),
          Spacer(),
          Column(
            children: [
              IconButton(onPressed: () {}, icon: Icon(Iconsax.heart, size: 30)),
              Text(
                comment.likes.toString(),
                style: appTextStyle.copyWith(
                  color:
                      isDark
                          ? Colors.white.withAlpha(100)
                          : Colors.black.withAlpha(100),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
