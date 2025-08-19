import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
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
                SizedBox(height: screenHeight * 0.2),
                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Text(
                    textAlign: TextAlign.center,
                    "Welcome Back!",
                    style: GoogleFonts.poppins(
                      fontSize: MediaQuery.sizeOf(context).width * 0.08,
                      fontWeight: FontWeight.w900,
                      color: Theme.of(context).colorScheme.primary,
                      letterSpacing: 6,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.05),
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
                SizedBox(height: 20),

                // Password field
                _buildRoundedTextField(
                  keyBoardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null) {
                      ref.read(errorProvider.notifier).state =
                          'please enter your name';
                      return ref.read(errorProvider);
                    }
                    ref.read(errorProvider.notifier).state = null;
                    return null;
                  },
                  screenHeight: screenHeight,
                  controller: passwordController,
                  label: "Password",
                  icon: Icons.lock_outline,
                  isPassword: true,
                  screenWidth: screenWidth,
                ),

                // Forget password
                Padding(
                  padding: const EdgeInsets.only(top: 15.0, bottom: 25),
                  child: InkWell(
                    onTap: () {
                      context.go('/forgotPassword');
                    },
                    child: Text(
                      "Forgot password?",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: screenWidth * 0.045,
                          fontWeight: FontWeight.w800,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: screenHeight * 0.1),
                InkWell(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      String email = emailController.text.trim();
                      String password = passwordController.text.trim();
                      context.go('/mainScreen');
                    }
                  },
                  child: Container(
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
                    height: screenHeight * 0.06,
                    child: Center(
                      child: Text(
                        'Sign In',
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Bottom text
                Padding(
                  padding: const EdgeInsets.only(top: 7, bottom: 25),
                  child: InkWell(
                    onTap: () {
                      context.go('/signUp');
                    },
                    child: Text(
                      "Create An Account?",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: screenWidth * 0.045,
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
