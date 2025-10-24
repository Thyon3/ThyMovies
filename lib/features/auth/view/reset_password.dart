import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_online_shopping_uil/features/auth/resetPassword/controllers/reset_password_controller.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/theme/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/widget/custom_textfield.dart';

class ResetPassword extends ConsumerStatefulWidget {
  ResetPassword({super.key, required this.email});
  final String email;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _ResetPasswordState();
  }
}

class _ResetPasswordState extends ConsumerState<ResetPassword> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmNewPasswrodController =
      TextEditingController();
  void init() {
    super.initState();
  }

  void dispose() {
    super.dispose();
    _newPasswordController.dispose();
    _confirmNewPasswrodController.dispose();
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
              SizedBox(height: screenHeight * 0.02),
              CustomTextfield(
                label: 'new password',
                isPassowrd: true,
                controller: _newPasswordController,
                keyboardType: TextInputType.text,
                prefixIcon: Icons.lock_open,
              ),
              SizedBox(height: screenHeight * 0.03),
              CustomTextfield(
                label: 'confirm new password',
                isPassowrd: true,
                controller: _confirmNewPasswrodController,
                keyboardType: TextInputType.text,
                prefixIcon: Icons.lock_sharp,
              ),
              SizedBox(height: screenHeight * 0.001),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      if (_newPasswordController.text ==
                          _confirmNewPasswrodController.text) {
                        ref
                            .watch(resetPasswordControllerProvider.notifier)
                            .resetPassword(
                              email: widget.email,
                              context: context,
                              newPassword: _newPasswordController.text,
                            );
                      } else {
                        Fluttertoast.showToast(
                          msg: 'passwords are not the same ',
                          toastLength: Toast.LENGTH_LONG,
                          gravity: ToastGravity.CENTER, // TOP, CENTER
                          backgroundColor: Colors.red,
                          textColor: Colors.white,
                          fontSize: 16.0,
                        );
                      }
                    },
                    child:
                        ref.watch(resetPasswordControllerProvider).isLoading
                            ? SpinKitThreeBounce(size: 30, color: Colors.green)
                            : Text(
                              'Reset Password',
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
                'password has been successfully changed now you can login using your new password',
                style: appTextStyle.copyWith(
                  fontSize: MediaQuery.sizeOf(context).width * 0.04,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  context.go('/login');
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
