import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_provider.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/theme/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/widget/custom_textfield.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _SignUpScreenState();
  }
}

class _SignUpScreenState extends ConsumerState<SignupScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  void init() {
    super.initState();
  }

  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final authState = ref.watch(authNotifierProvider);
    // ref.listen<AsyncValue<User?>>(authNotifierProvider, (previous, next) {
    //   next.whenOrNull(
    //     error: (err, _) {
    //       ScaffoldMessenger.of(
    //         context,
    //       ).showSnackBar(SnackBar(content: Text(err.toString())));
    //     },
    //   );
    // });
    return Scaffold(
      backgroundColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: MediaQuery.sizeOf(context).height * 0.1),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.04,
                  vertical: screenHeight * 0.02,
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.08,
                    vertical: screenHeight * 0.02,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: isDark ? Colors.black54 : Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1), // soft shadow
                        blurRadius: 12, // how soft the shadow edge is
                        spreadRadius: 2, // how far the shadow spreads
                        offset: Offset(
                          0,
                          6,
                        ), // x=0 (centered), y=6 (slight drop)
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            Text(
                              'Thyon Movies',
                              style: appTextStyle.copyWith(
                                fontSize: screenWidth * 0.08,
                                fontWeight: FontWeight.w600,
                                color: Theme.of(
                                  context,
                                ).colorScheme.primary.withAlpha(160),
                              ),
                            ),

                            Text(
                              'share your mind for everyone',
                              style: appTextStyle.copyWith(
                                fontSize: screenWidth * 0.04,
                                fontWeight: FontWeight.w500,
                                color: Theme.of(
                                  context,
                                ).colorScheme.primary.withAlpha(80),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.04),

                      Text(
                        'User Name',
                        style: appTextStyle.copyWith(
                          fontSize: screenWidth * 0.05,
                          fontWeight: FontWeight.w600,
                          color:
                              isDark
                                  ? Colors.white54
                                  : const Color.fromARGB(167, 0, 0, 0),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.007),
                      CustomTextfield(
                        label: 'what should we call you? ',
                        isPassowrd: false,
                        controller: _userNameController,
                        keyboardType: TextInputType.text,
                        prefixIcon: Icons.person_outline,
                      ),
                      SizedBox(height: screenHeight * 0.03),

                      Text(
                        'Email',
                        style: appTextStyle.copyWith(
                          fontSize: screenWidth * 0.05,
                          fontWeight: FontWeight.w600,
                          color:
                              isDark
                                  ? Colors.white54
                                  : const Color.fromARGB(167, 0, 0, 0),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.007),
                      CustomTextfield(
                        label: 'Enter Your email',
                        isPassowrd: false,
                        controller: _emailController,
                        keyboardType: TextInputType.text,
                        prefixIcon: Icons.email_outlined,
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      Text(
                        'Password',
                        style: appTextStyle.copyWith(
                          fontSize: screenWidth * 0.05,
                          fontWeight: FontWeight.w600,
                          color:
                              isDark
                                  ? Colors.white54
                                  : const Color.fromARGB(167, 0, 0, 0),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.007),
                      CustomTextfield(
                        label: 'Enter Your password',
                        isPassowrd: true,
                        controller: _passwordController,
                        keyboardType: TextInputType.text,
                        prefixIcon: Icons.lock_outlined,
                      ),

                      SizedBox(height: screenHeight * 0.04),
                      ElevatedButton(
                        onPressed:
                            authState.isLoading
                                ? null // disable button when loading
                                : () {
                                  ref
                                      .read(authNotifierProvider.notifier)
                                      .signUp(
                                        _userNameController.text,
                                        _emailController.text,
                                        _passwordController.text,
                                        context,
                                      );
                                },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          padding: EdgeInsets.symmetric(
                            horizontal: MediaQuery.sizeOf(context).width * 0.26,
                            vertical: MediaQuery.sizeOf(context).height * 0.009,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 5,
                        ),
                        child:
                            authState.isLoading
                                ? CircularProgressIndicator()
                                : Text(
                                  'Sign Up',
                                  style: appTextStyle.copyWith(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.sizeOf(context).width * 0.06,
                                  ),
                                ),
                      ),
                      SizedBox(height: screenHeight * 0.002),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an Account?",
                            style: appTextStyle.copyWith(
                              fontSize: screenWidth * 0.037,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              context.go('/login');
                            },
                            child: Text(
                              'Sign In',
                              style: appTextStyle.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {
                          ref.watch(themeProvider.notifier).toggleTheme();
                        },
                        icon: Icon(Icons.abc),
                      ),
                    ],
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
