import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/features/profile/controller/get_profile.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class ProfileSection extends ConsumerWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(getProfileProvider);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return currentUser.when(
      data: (user) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: screenWidth * 0.13,
              backgroundColor: Colors.grey[300],
              backgroundImage:
                  user?.profileImage != null
                      ? CachedNetworkImageProvider(user!.profileImage!)
                      : null,
              child:
                  user?.profileImage == null
                      ? Icon(
                        Icons.person,
                        size: screenWidth * 0.12,
                        color: Colors.grey[700],
                      )
                      : null,
            ),
            SizedBox(width: screenWidth * 0.06),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.name ?? 'User',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.lato(
                    textStyle: TextStyle(fontSize: screenWidth * 0.04),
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
                          '67',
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
                          '54',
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
      },
      loading: () => Center(child: CircularProgressIndicator()),
      error:
          (error, stackTrace) => Center(
            child: Icon(
              Icons.error,
              size: screenWidth * 0.12,
              color: Colors.red,
            ),
          ),
    );
  }
}
