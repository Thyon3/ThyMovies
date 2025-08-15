import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:get/route_manager.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPassword extends ConsumerStatefulWidget {
  const ForgotPassword({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends ConsumerState<ForgotPassword> {
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(color: Colors.black),
        child: Form(
          key: _formKey,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Column(
                    children: [
                      Text(
                        textAlign: TextAlign.center,
                        "Reset Password",
                        style: GoogleFonts.poppins(
                          fontSize: MediaQuery.sizeOf(context).width * 0.07,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.primary,
                          letterSpacing: 4,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 0,
                        ),
                        child: Text(
                          textAlign: TextAlign.center,
                          "Enter Your email to get verification code",
                          style: GoogleFonts.lato(
                            fontSize: MediaQuery.sizeOf(context).width * 0.045,
                            fontWeight: FontWeight.w500,
                            // color: Theme.of(context).colorScheme.tertiary,
                            color: Colors.white54,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.03),
                // Username field
                _buildRoundedTextField(
                  keyBoardType: TextInputType.text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      ref.read(errorProvider.notifier).state =
                          'please enter your email';
                      return ref.read(errorProvider);
                    }
                    if (!GetUtils.isEmail(value)) {
                      ref.read(errorProvider.notifier).state =
                          'please enter a valid email address';
                      return ref.read(errorProvider);
                    }
                    ref.read(errorProvider.notifier).state = null;
                    return null;
                  },
                  screenHeight: screenHeight,
                  controller: emailController,
                  label: "Email",
                  icon: Icons.email_outlined,
                  isPassword: false,
                  screenWidth: screenWidth,
                ),

                // Bottom text
                Padding(
                  padding: EdgeInsets.only(
                    bottom: 25,
                    left: MediaQuery.sizeOf(context).width * 0.6,
                  ),
                  child: TextButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text(
                              'Check Your Email',
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            content: Text(
                              'We have sent password recovery instructions to your email ',
                              style: GoogleFonts.lato(
                                textStyle: TextStyle(fontSize: 20),
                              ),
                            ),
                            actions: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  height: 40,
                                  width: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(40),
                                    gradient: LinearGradient(
                                      colors: [Colors.white38, Colors.white],
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Ok',
                                      style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                      // context.go('/login');
                    },
                    child: Text(
                      "Next",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: screenWidth * 0.05,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoundedTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isPassword,
    required double screenWidth,
    required double screenHeight,
    required String? Function(String?)? validator,
    required TextInputType keyBoardType,
  }) {
    final isObscured = ref.watch(obscureTextProvider.notifier);
    final obscureText = ref.watch(obscureTextProvider);
    final errorText = ref.watch(errorProvider);

    // Clear error when user starts typing
    void clearErrorOnInput(String value) {
      if (errorText != null && value.isNotEmpty) {
        ref.read(errorProvider.notifier).state = null;
      }
    }

    return Container(
      width: screenWidth * 0.8,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.secondary,
            Theme.of(context).colorScheme.secondary,
          ],
        ),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: [
          SizedBox(width: 20),
          Icon(icon, color: Colors.white, size: 40),
          SizedBox(width: 20),
          Expanded(
            child: TextFormField(
              controller: controller,
              obscureText: isPassword && obscureText,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              cursorColor: Colors.white,
              onChanged: clearErrorOnInput, // Clear error when input changes
              decoration: InputDecoration(
                errorText: errorText, // Display error inside the field
                errorStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(color: Colors.white),
                ),
                hintText: label,
                hintStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(color: Colors.white, fontSize: 20),
                ),
                suffixIcon:
                    isPassword
                        ? IconButton(
                          icon: Icon(
                            color: Colors.black,
                            obscureText
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            isObscured.state = !obscureText;
                          },
                        )
                        : Icon(Icons.app_registration_rounded),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
              keyboardType: keyBoardType,
              validator: validator,
            ),
          ),
        ],
      ),
    );
  }
}

final obscureTextProvider = StateProvider<bool>((ref) {
  return true;
});

final errorProvider = StateProvider<String?>((ref) {
  return null;
});
