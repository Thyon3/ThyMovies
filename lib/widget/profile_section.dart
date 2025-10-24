import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/features/follows/controllers/following_controller.dart';
import 'package:responsive_online_shopping_uil/features/profile/controller/get_profile.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:shimmer/shimmer.dart';

class ProfileSection extends ConsumerWidget {
  const ProfileSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(getProfileProvider);
    final followsAsync = ref.watch(followsControllerProvider);

    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return currentUser.when(
      data: (user) {
        if (user == null) {
          return const Center(child: Text('No user data available'));
        }

        return followsAsync.when(
          data: (fData) {
            final followers = fData.$1;
            final following = fData.$2;
            debugPrint('inside of the profile section ');
            debugPrint('followers $followers');
            debugPrint('following $following');
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile picture
                CircleAvatar(
                  radius: screenWidth * 0.13,
                  backgroundImage:
                      user.profileImage?.isNotEmpty ?? false
                          ? CachedNetworkImageProvider(user.profileImage!)
                          : const AssetImage('assets/images/profile.png')
                              as ImageProvider,
                  child:
                      user.profileImage?.isNotEmpty ?? false
                          ? null
                          : Icon(
                            Icons.person,
                            size: screenWidth * 0.12,
                            color: Colors.grey[700],
                          ),
                ),
                SizedBox(width: screenWidth * 0.06),
                // Name + stats
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        user.name.isNotEmpty ? user.name : 'User',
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
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildStatItem(
                                'Posts',
                                '7' ?? '0',
                                constraints.maxWidth / 3,
                              ),
                              _buildStatItem(
                                'Followers',
                                (followers?.followersCount ?? 0).toString(),
                                constraints.maxWidth / 3,
                              ),
                              _buildStatItem(
                                'Following',
                                (following?.followingCount ?? 0).toString(),
                                constraints.maxWidth / 3,
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
          loading: () => _buildSkeletonLoader(screenWidth, screenHeight),
          error:
              (error, stackTrace) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Failed to load stats: $error'),
                    TextButton(
                      onPressed:
                          () =>
                              ref
                                  .read(followsControllerProvider.notifier)
                                  .load(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
        );
      },
      loading: () => _buildSkeletonLoader(screenWidth, screenHeight),
      error:
          (error, stackTrace) =>
              Center(child: Text('Failed to load profile: $error')),
    );
  }

  Widget _buildStatItem(String label, String count, double maxWidth) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            count,
            style: appTextStyle.copyWith(
              fontSize: maxWidth * 0.12,
              fontWeight: FontWeight.w300,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            label,
            style: appTextStyle.copyWith(
              fontSize: maxWidth * 0.1,
              fontWeight: FontWeight.w400,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonLoader(double screenWidth, double screenHeight) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: screenWidth * 0.13,
            backgroundColor: Colors.grey[300],
          ),
          SizedBox(width: screenWidth * 0.06),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: screenWidth * 0.3,
                  height: screenHeight * 0.03,
                  color: Colors.grey[300],
                ),
                SizedBox(height: screenHeight * 0.01),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: List.generate(
                    3,
                    (_) => Column(
                      children: [
                        Container(
                          width: screenWidth * 0.1,
                          height: screenHeight * 0.02,
                          color: Colors.grey[300],
                        ),
                        SizedBox(height: screenHeight * 0.005),
                        Container(
                          width: screenWidth * 0.15,
                          height: screenHeight * 0.015,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
