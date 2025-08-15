import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/controller/auth_controller.dart';
import 'package:responsive_online_shopping_uil/models/onboarding_screen.dart';
import 'package:responsive_online_shopping_uil/utils/constants/app_text_style.dart';

class OnBoardingScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    // TODO: implement createState
    return _OnBoardingScreenState();
  }
}

class _OnBoardingScreenState extends ConsumerState<OnBoardingScreen> {
  PageController _pageController = PageController();
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.only(
                top: MediaQuery.sizeOf(context).height * 0.04,
                bottom: 10,
                right: 50,
                left: 50,
              ),
              child: SizedBox(
                child: PageView.builder(
                  scrollDirection: Axis.horizontal,
                  controller: _pageController,
                  itemCount: onBoardingScreenItemsList.length,
                  onPageChanged: (value) {
                    setState(() {
                      currentIndex = value;
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = onBoardingScreenItemsList[index];
                    return Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.asset(
                            item.imageAddress,
                            height: MediaQuery.sizeOf(context).height * 0.45,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 40),
                        Text(
                          item.headline,
                          textAlign: TextAlign.center,
                          style: AppTextStyle.headlineLarge(context).copyWith(
                            fontSize: MediaQuery.sizeOf(context).width * 0.06,
                            fontWeight: FontWeight.w900,
                            height: 1.2,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          textAlign: TextAlign.center,
                          item.description,
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(fontSize: 16),
                            color: const Color.fromARGB(226, 158, 158, 158),
                          ),
                        ),
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.078,
                        ),
                        Center(
                          child: SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.3,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(
                                onBoardingScreenItemsList.length,
                                (index) {
                                  return Container(
                                    width: currentIndex == index ? 30 : 11,
                                    height: currentIndex == index ? 10 : 11,
                                    decoration: BoxDecoration(
                                      color:
                                          currentIndex == index
                                              ? Colors.white
                                              : Theme.of(
                                                context,
                                              ).colorScheme.primary,

                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            Positioned(
              top: MediaQuery.sizeOf(context).height * 0.77,
              left: MediaQuery.sizeOf(context).width * 0.16,
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      // set isFirstTime to false
                      final authController =
                          ref
                              .watch(authControllerProvider.notifier)
                              .setIsFirstTime();
                      context.go('/signUp');
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 0,
                      ),
                      width: MediaQuery.sizeOf(context).width * 0.7,
                      height: MediaQuery.sizeOf(context).height * 0.06,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Center(
                        child: Text(
                          'Create Account',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.ubuntu(
                            textStyle: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  InkWell(
                    onTap: () {
                      context.go('/login');
                    },
                    child: Text(
                      'Already have an Account? ',
                      style: GoogleFonts.ubuntu(
                        textStyle: TextStyle(
                          fontSize: 20,
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
