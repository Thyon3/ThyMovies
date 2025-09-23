import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_provider.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/theme/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/widget/custom_textfield.dart';
import 'package:responsive_online_shopping_uil/widget/elevated_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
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
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.08,
            vertical: screenHeight * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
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
              SizedBox(height: screenHeight * 0.01),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      context.go('/forgotPassword');
                    },
                    child: Text(
                      "Forgot password?",
                      style: appTextStyle.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: screenHeight * 0.04),
              CustomElevatedButton(
                label: 'Login',
                isloading: authState.isLoading,
                onpressed:
                    authState.isLoading
                        ? () {}
                        : () {
                          ref
                              .read(authNotifierProvider.notifier)
                              .login(
                                _emailController.text,
                                _passwordController.text,
                                context,
                              );
                        },
              ),
              SizedBox(height: screenHeight * 0.002),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an Account?",
                    style: appTextStyle.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      context.go('/singUp');
                    },
                    child: Text(
                      'Sign Up',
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
    );
  }
}
