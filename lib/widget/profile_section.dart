import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/widget/profile_section_button.dart';

class ProfileSection extends ConsumerWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: screenWidth * 0.13,
          backgroundImage: AssetImage("user.profileImage"),
        ),
        SizedBox(width: screenWidth * 0.06),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              user.name,
              style: GoogleFonts.lato(
                textStyle: TextStyle(
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w800,
                  color:
                      isDark
                          ? Colors.white.withAlpha(200)
                          : Colors.black.withAlpha(200),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.01),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '284',
                      style: appTextStyle.copyWith(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'posts',
                      style: appTextStyle.copyWith(
                        fontSize: screenWidth * 0.033,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: screenWidth * 0.07),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ' userPosts.length.toString()',
                      style: appTextStyle.copyWith(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'followers',
                      style: appTextStyle.copyWith(
                        fontSize: screenWidth * 0.033,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: screenWidth * 0.07),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'erPosts.length.toString()',
                      style: appTextStyle.copyWith(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'following',
                      style: appTextStyle.copyWith(
                        fontSize: screenWidth * 0.033,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
