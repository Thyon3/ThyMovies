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

    return currentUser.when(
      data: (user) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile picture
            CircleAvatar(
              radius: screenWidth * 0.13,
              backgroundImage:
                  user?.profileImage != null && user!.profileImage!.isNotEmpty
                      ? CachedNetworkImageProvider(user.profileImage!)
                      : const AssetImage('assets/profile/image.png')
                          as ImageProvider,
              child:
                  (user?.profileImage == null && user!.profileImage!.isEmpty)
                      ? Icon(
                        Icons.person,
                        size: screenWidth * 0.12,
                        color: Colors.grey[700],
                      )
                      : null,
            ),
            SizedBox(width: screenWidth * 0.06),
            // Name + stats
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User name
                  Text(
                    user?.name ?? 'User',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.lato(
                      textStyle: TextStyle(
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  // Posts / Followers / Following
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatItem('Posts', '284', screenWidth),
                      _buildStatItem('Followers', '67', screenWidth),
                      _buildStatItem('Following', '54', screenWidth),
                    ],
                  ),
                ],
              ),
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

  Widget _buildStatItem(String label, String count, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          count,
          style: appTextStyle.copyWith(
            fontSize: screenWidth * 0.04,
            fontWeight: FontWeight.w300,
          ),
        ),
        Text(
          label,
          style: appTextStyle.copyWith(
            fontSize: screenWidth * 0.033,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
