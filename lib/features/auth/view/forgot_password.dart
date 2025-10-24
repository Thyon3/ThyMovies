import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';
import 'package:responsive_online_shopping_uil/features/auth/forgotPassword/controller/forgotPassword_controller.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/theme/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/widget/custom_textfield.dart';
import 'package:responsive_online_shopping_uil/widget/elevated_button.dart';

class ForgotPassword extends ConsumerStatefulWidget {
  const ForgotPassword({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _ForgotPasswordState();
  }
}

class _ForgotPasswordState extends ConsumerState<ForgotPassword> {
  final TextEditingController _emailController = TextEditingController();

  void init() {
    super.initState();
  }

  void dispose() {
    super.dispose();
    _emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;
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
                'Reset your Password',
                style: appTextStyle.copyWith(
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w600,
                  color:
                      isDark
                          ? Colors.white54
                          : const Color.fromARGB(167, 0, 0, 0),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),
              CustomTextfield(
                label: 'Enter Your email',
                isPassowrd: false,
                controller: _emailController,
                keyboardType: TextInputType.text,
                prefixIcon: Icons.email_outlined,
              ),

              SizedBox(height: screenHeight * 0.001),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      // showConfirmationDialog(context);   show this on success
                      ref
                          .watch(forgotpasswordControllerProvider.notifier)
                          .forgotPassword(
                            email: _emailController.text,
                            context: context,
                          );
                    },
                    child:
                        ref.watch(forgotpasswordControllerProvider).isLoading
                            ? SpinKitThreeBounce(size: 30, color: Colors.green)
                            : Text(
                              'Send Reset Code',
                              style: appTextStyle.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize:
                                    MediaQuery.sizeOf(context).width * 0.04,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.002),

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

  void showConfirmationDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: isDark ? Colors.grey[900]! : Colors.grey[200]!,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                textAlign: TextAlign.center,
                'we have sent 4 digit confirmation code to your email ',
                style: appTextStyle.copyWith(
                  fontSize: MediaQuery.sizeOf(context).width * 0.04,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  context.go('/verifyPassword');
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.sizeOf(context).width * 0.2,
                    vertical: MediaQuery.sizeOf(context).height * 0.0013,
                  ),
                ),
                child: Text(
                  'Okay',
                  style: appTextStyle.copyWith(
                    color: Colors.white,
                    fontSize: MediaQuery.sizeOf(context).width * 0.05,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
