import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';
import 'package:responsive_online_shopping_uil/features/books/controllers/book_provider.dart';
import 'package:responsive_online_shopping_uil/features/books/controllers/user_book.dart';
import 'package:responsive_online_shopping_uil/model/book.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/theme/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/widget/book_card.dart';
import 'package:responsive_online_shopping_uil/widget/home_screen_custom_text_field.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  int _page = 1;
  final int _limit = 10;

  @override
  void initState() {
    super.initState();
    // Fetch the first 10 books when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(userBookProvider.notifier)
          .getUserBookRecomedations(
            page: _page,
            limit: _limit,
            isRefresh: true,
          );
    });

    // Add scroll listener for pagination
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !ref.read(userBookProvider).isLoading &&
          _page <= ref.read(userBookProvider.notifier).totalPages) {
        _page++;
        ref
            .read(userBookProvider.notifier)
            .getUserBookRecomedations(page: _page, limit: _limit);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;
    double screenHeight = MediaQuery.sizeOf(context).height;
    double screenWidth = MediaQuery.sizeOf(context).width;
    Color primaryColor = Theme.of(context).colorScheme.primary;

    // Watch the book list state
    final booksState = ref.watch(userBookProvider);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          _page = 1;
          await ref
              .read(userBookProvider.notifier)
              .getUserBookRecomedations(
                page: _page,
                limit: _limit,
                isRefresh: true,
              );
        },
        child: SingleChildScrollView(
          controller: _scrollController,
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
                              backgroundImage:
                                  user.profileImage != null
                                      ? NetworkImage(user.profileImage!)
                                      : AssetImage(
                                            "assets/images/default_user.png",
                                          )
                                          as ImageProvider,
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
                                  onPressed: () {
                                    // Handle notification tap
                                  },
                                  icon: Icon(
                                    Iconsax.notification5,
                                    color: primaryColor,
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
                        '43', // Replace with dynamic notification count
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
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: screenWidth * 0.03,
                  right: screenWidth * 0.03,
                  bottom: screenHeight * 0.05,
                ),
                child: booksState.when(
                  data: (books) {
                    return Column(
                      children: [
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount:
                              books.length +
                              (_page <=
                                      ref
                                          .read(userBookProvider.notifier)
                                          .totalPages
                                  ? 1
                                  : 0),
                          itemBuilder: (context, index) {
                            if (index == books.length) {
                              return Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }
                            final book = books[index];
                            return Column(
                              children: [
                                BookCard(book: book),
                                SizedBox(height: screenHeight * 0.06),
                              ],
                            );
                          },
                        ),
                      ],
                    );
                  },
                  loading: () => Center(child: CircularProgressIndicator()),
                  error:
                      (error, stack) => Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Error: $error'),
                            ElevatedButton(
                              onPressed: () {
                                _page = 1;
                                ref
                                    .read(userBookProvider.notifier)
                                    .getUserBookRecomedations(
                                      page: _page,
                                      limit: _limit,
                                      isRefresh: true,
                                    );
                              },
                              child: Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
