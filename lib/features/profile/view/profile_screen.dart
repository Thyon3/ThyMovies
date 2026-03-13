import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';
import 'package:responsive_online_shopping_uil/features/profile/controller/get_profile.dart';
import 'package:responsive_online_shopping_uil/features/profile/widget/my_posts.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/widget/profile_section.dart';
import 'package:responsive_online_shopping_uil/widget/profile_section_bar.dart';
import 'package:responsive_online_shopping_uil/widget/profile_section_button.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _ProfileScreenState();
  }
}

class _ProfileScreenState extends ConsumerState<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(getProfileProvider);
    final screenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return currentUser.when(
      data: (data) {
        if (data == null) {
          return Center(child: Text('user data not found'));
        }
        return Scaffold(
          key: _scaffoldKey,
          body: SafeArea(
            child: NestedScrollView(
              headerSliverBuilder:
                  (context, innerBoxIsScrolled) => [
                    // 🔹 Top section (username + menu icons)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05,
                        ),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data?.name ?? 'User',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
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
                                const Spacer(),
                                IconButton(
                                  onPressed: () {
                                    if (mounted) {
                                      // Add your logic here, e.g., async operations
                                      // Example: perform some action only if mounted
                                    }
                                  },
                                  icon: Icon(
                                    Icons.add_circle_outline_sharp,
                                    size: screenWidth * 0.07,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.settings,
                                    size: screenWidth * 0.07,
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.01),
                              ],
                            ),
                            SizedBox(height: screenHeight * 0.04),
                            const ProfileSection(),
                            SizedBox(height: screenHeight * 0.03),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ProfileSectionButton(
                                  label: 'Edit Profile',
                                  onTap: () {
                                    if (mounted) {
                                      context.push('/editProrileScreen');
                                    }
                                  },
                                ),
                                ProfileSectionButton(
                                  label: 'Share Profile',
                                  onTap: () {
                                    if (mounted) {
                                      // Add your logic here, e.g., async operations
                                      // Example: perform some action only if mounted
                                    }
                                  },
                                ),
                              ],
                            ),
                            SizedBox(height: screenHeight * 0.01),
                          ],
                        ),
                      ),
                    ),
                    // 🔹 Sticky TabBar
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: _SliverTabBarDelegate(
                        decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        tabBar: TabBar(
                          controller: _tabController,
                          indicatorColor: Theme.of(context).colorScheme.primary,
                          labelColor: Theme.of(context).colorScheme.primary,
                          unselectedLabelColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? Colors.white
                                  : Colors.black,
                          tabs: const [
                            Tab(icon: Icon(Icons.grid_on)), // posts
                            Tab(icon: Icon(Icons.movie)), // reels
                            Tab(icon: Icon(Icons.person_pin)), // tagged
                          ],
                        ),
                      ),
                    ),
                  ],
              // 🔹 Tab content
              body: TabBarView(
                controller: _tabController,
                children: [
                  // Posts tab (using GridView as in previous examples)
                  MyPosts(),
                  // Reels tab
                  const Center(child: Text("Reels content")),
                  // Tagged tab
                  const Center(child: Text("Tagged content")),
                ],
              ),
            ),
          ),
        );
      },
      error: (error, StackTrace) {
        return Center(child: Text('something went wrong $error'));
      },
      loading: () {
        return Center(child: CircularProgressIndicator());
      },
    );
  }

  // logout confirmation alert dialog
  void showConfirmationLogout(BuildContext context, WidgetRef ref) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                backgroundColor: Colors.black87,
                radius: 40,
                child: Icon(
                  Icons.logout,
                  color: Theme.of(context).colorScheme.primary,
                  size: 30,
                ),
              ),
              SizedBox(height: 7),
              Text(
                textAlign: TextAlign.center,
                'Are you sure you want to logout? ',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: screenWidth * 0.3,
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white : Colors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'Cancel',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.05),
                  InkWell(
                    onTap: () {
                      ref.watch(authControllerProvider.notifier).logOut();
                      context.go('/login');
                    },
                    child: Container(
                      width: screenWidth * 0.3,
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'Logout',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  final BoxDecoration? decoration;

  _SliverTabBarDelegate({required this.tabBar, this.decoration});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      decoration:
          decoration ??
          BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                offset: const Offset(0, 2),
                blurRadius: 4,
              ),
            ],
          ),
      child: tabBar,
    );
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(covariant _SliverTabBarDelegate oldDelegate) {
    return oldDelegate.tabBar != tabBar || oldDelegate.decoration != decoration;
  }
}
