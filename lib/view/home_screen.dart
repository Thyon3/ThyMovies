import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/controller/auth_controller.dart';
import 'package:responsive_online_shopping_uil/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/models/user.dart';
import 'package:responsive_online_shopping_uil/utils/constants/app_text_style.dart';
import 'package:responsive_online_shopping_uil/widgets/caregory_chips.dart';
import 'package:responsive_online_shopping_uil/widgets/home_screen_search_filed.dart';
import 'package:responsive_online_shopping_uil/widgets/product_grid.dart';
import 'package:responsive_online_shopping_uil/widgets/sale_banner.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() {
    // TODO: implement createState
    return _HomeScreenState();
  }
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void dispose() {
    searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.sizeOf(context).height;
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeController = ref.watch(ThemeProvider.notifier);
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: screenHeight,
          width: screenWidth,
          child: ListView(
            children: [
              Padding(
                padding: EdgeInsets.only(right: 20, left: 20, top: 15),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundImage: AssetImage(
                                'assets/images/image.png',
                              ),
                            ),
                            SizedBox(width: screenWidth * 0.03),
                            Column(
                              children: [
                                Text(
                                  'Hello ${user.name}',
                                  style: GoogleFonts.eduNswActFoundation(
                                    textStyle: TextStyle(
                                      fontSize:
                                          MediaQuery.sizeOf(context).width *
                                          0.04,
                                      fontWeight: FontWeight.w900,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                ),
                                Text(
                                  'Good Morning',
                                  style: GoogleFonts.lato(
                                    textStyle: TextStyle(
                                      fontSize:
                                          MediaQuery.sizeOf(context).width *
                                          0.03,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Iconsax.notification, size: 30),
                            ),
                            IconButton(
                              onPressed: () {
                                context.go('/cartScreen');
                              },
                              icon: Icon(Iconsax.shopping_bag, size: 30),
                            ),
                            IconButton(
                              onPressed: () {
                                themeController.toggleTheme();
                              },
                              icon:
                                  isDark
                                      ? Icon(Icons.sunny, size: 30)
                                      : Icon(Iconsax.moon5, size: 30),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.03),
                    // Search field
                    HomeScreenSearchFiled(searchController: searchController),

                    SizedBox(height: screenHeight * 0.05),
                    // category chips
                    CaregoryChips(),

                    SizedBox(height: screenHeight * 0.02),

                    // sale banner
                    SaleBanner(),
                    SizedBox(height: screenHeight * 0.02),
                    Row(
                      children: [
                        Text(
                          'popular Products',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Spacer(),
                        TextButton(
                          onPressed: () {
                            context.go('/allProducts');
                          },
                          child: Text(
                            'See All',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // product grid
                    ProductGrid(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
