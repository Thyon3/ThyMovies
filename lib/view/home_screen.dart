import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/theme/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/utils/number_string.dart';
import 'package:responsive_online_shopping_uil/widget/book_card.dart';
import 'package:responsive_online_shopping_uil/widget/home_screen_custom_text_field.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() {
    // TODO: implement createState
    return _HomeScreenState();
  }
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  void initState() {
    super.initState();
  }

  void dispose() {
    super.dispose();
    _searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;
    double screenHeight = MediaQuery.sizeOf(context).height;
    double screenWidth = MediaQuery.sizeOf(context).width;
    Color priamryColor = Theme.of(context).colorScheme.primary;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  padding: EdgeInsets.only(
                    top: screenHeight * 0.09,
                    right: screenWidth * 0.03,
                    left: screenWidth * 0.03,
                    bottom: 5,
                  ),
                  height: screenHeight * 0.25,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.primary,
                      ],
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: screenWidth * 0.036,
                            backgroundColor: Colors.white,
                            backgroundImage: AssetImage("user.profileImage"),
                          ),
                          SizedBox(width: screenWidth * 0.01),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hello, ${user.name}',
                                style: appTextStyle.copyWith(
                                  fontSize: screenWidth * 0.025,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Looking for a Book today?',
                                style: appTextStyle.copyWith(
                                  fontSize: screenWidth * 0.017,
                                  color: Colors.white.withAlpha(170),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Container(
                            width: screenWidth * 0.065,
                            height: screenWidth * 0.065,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Iconsax.notification5,
                                  color: priamryColor,
                                  size: screenHeight * 0.05,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.02),

                      Padding(
                        padding: EdgeInsets.only(top: 5, left: 20, right: 20),
                        child: HomeScreenCustomTextField(
                          label: 'Search',
                          keyboardType: TextInputType.text,
                          controller: _searchController,
                          prefixIcon: Icons.search_rounded,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: screenHeight * 0.086,
                  left: screenWidth * 0.342,
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue,
                    ),

                    child: Text(
                      '43',
                      style: appTextStyle.copyWith(
                        fontSize: screenWidth * 0.015,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () {
                ref.read(themeProvider.notifier).toggleTheme();
              },
              icon: Icon(Icons.abc),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: screenWidth * 0.03,
                right: screenWidth * 0.02,
                bottom: screenHeight * 0.05,
              ),
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];
                  return Column(
                    children: [
                      BookCard(book: book),
                      SizedBox(height: screenHeight * 0.06),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
