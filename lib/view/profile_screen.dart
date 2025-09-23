import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';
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
    final screenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      key: _scaffoldKey,
      drawer: Container(
        padding: EdgeInsets.symmetric(horizontal: 5),
        width: screenWidth * 0.7,
        decoration: BoxDecoration(color: isDark ? Colors.black : Colors.white),
        child: Column(
          children: [
            SizedBox(height: screenHeight * 0.08),
            Row(
              children: [
                Spacer(),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.close,
                    size: screenWidth * 0.08,
                    color: Theme.of(context).colorScheme.primary.withAlpha(150),
                  ),
                ),
              ],
            ),
            CircleAvatar(
              radius: screenWidth * 0.2,
              backgroundImage: AssetImage("user.profileImage"),
            ),
            SizedBox(height: screenHeight * 0.01),
            Text(
              user.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: appTextStyle.copyWith(
                fontSize: screenWidth * 0.06,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              user.email,
              style: appTextStyle.copyWith(
                fontSize: screenWidth * 0.03,
                fontWeight: FontWeight.w500,
              ),
            ),

            // horizontal line
            SizedBox(height: screenHeight * 0.04),
            ListTile(
              visualDensity: VisualDensity(horizontal: 2, vertical: 3),
              leading: Icon(
                Icons.home_filled,
                color: Theme.of(context).colorScheme.primary.withAlpha(140),
                size: screenWidth * 0.08,
              ),
              title: Text(
                'Home page',
                style: appTextStyle.copyWith(
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w500,
                  color:
                      isDark
                          ? Colors.white.withAlpha(190)
                          : Colors.black.withAlpha(190),
                ),
              ),
              onTap: () {},
            ),
            // SizedBox(height: screenHeight * 0.001),
            ListTile(
              visualDensity: VisualDensity(horizontal: 2, vertical: 3),
              leading: Icon(
                Icons.settings,
                color: Theme.of(context).colorScheme.primary.withAlpha(140),
                size: screenWidth * 0.08,
              ),
              title: Text(
                'Settings',
                style: appTextStyle.copyWith(
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w500,
                  color:
                      isDark
                          ? Colors.white.withAlpha(190)
                          : Colors.black.withAlpha(190),
                ),
              ),
              onTap: () {
                // context.go('/settingsScreen');
              },
            ),
            ListTile(
              visualDensity: VisualDensity(horizontal: 2, vertical: 3),
              leading: Icon(
                Icons.person_2_outlined,
                color: Theme.of(context).colorScheme.primary.withAlpha(140),
                size: screenWidth * 0.08,
              ),
              title: Text(
                'Edit profile',
                style: appTextStyle.copyWith(
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w500,
                  color:
                      isDark
                          ? Colors.white.withAlpha(190)
                          : Colors.black.withAlpha(190),
                ),
              ),
              onTap: () {
                // context.go('/homeScreen');
              },
            ),
            Spacer(),
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.white, width: 3),
              ),
              visualDensity: VisualDensity(horizontal: 2, vertical: 3),
              leading: IconButton(
                onPressed: () {
                  showConfirmationLogout(context, ref);
                },
                icon: Icon(
                  Icons.logout,
                  color: Theme.of(context).colorScheme.primary.withAlpha(140),
                  size: screenWidth * 0.08,
                ),
              ),
              title: Text(
                'Logout',
                style: appTextStyle.copyWith(
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w500,
                  color:
                      isDark
                          ? Colors.white.withAlpha(190)
                          : Colors.black.withAlpha(190),
                ),
              ),
              onTap: () {
                // context.go('/homeScreen');
              },
            ),
            SizedBox(height: screenHeight * 0.02),
          ],
        ),
      ),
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
                              user.name,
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
                              onPressed: () {
                                if (mounted) {
                                  _scaffoldKey.currentState?.openDrawer();
                                }
                              },
                              icon: Icon(Icons.menu, size: screenWidth * 0.07),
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
                                  // Add your logic here, e.g., async operations
                                  // Example: perform some action only if mounted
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
                    TabBar(
                      controller: _tabController,
                      indicatorColor: Colors.black,
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.grey,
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
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 2,
                ),
                itemCount: 30,
                itemBuilder:
                    (context, index) => Container(color: Colors.grey[300]),
              ),
              // Reels tab
              const Center(child: Text("Reels content")),
              // Tagged tab
              const Center(child: Text("Tagged content")),
            ],
          ),
        ),
      ),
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

/// Helper class for sticky TabBar
class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;
  _SliverTabBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: _tabBar);
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) => false;
}
