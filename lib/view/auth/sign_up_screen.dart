import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    phoneNumberController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Container(
        height: screenHeight,
        width: screenWidth,
        decoration: const BoxDecoration(color: Colors.black),
        child: SingleChildScrollView(
          // physics: NeverScrollableScrollPhysics(),
          child: Form(
            key: _formKey,
            child: SafeArea(
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.1),
                  Padding(
                    padding: const EdgeInsets.only(top: 50),
                    child: Text(
                      textAlign: TextAlign.center,
                      "Create Your Account",
                      style: GoogleFonts.poppins(
                        fontSize: MediaQuery.sizeOf(context).width * 0.08,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.05),
                  _buildRoundedTextField(
                    keyBoardType: TextInputType.text,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        ref.read(errorProvider.notifier).state =
                            'please enter your Name';
                        return ref.read(errorProvider);
                      }
                      ref.read(errorProvider.notifier).state = null;
                      return null;
                    },
                    screenHeight: screenHeight,
                    controller: nameController,
                    label: "Name",
                    icon: Icons.person_outline,
                    isPassword: false,
                    screenWidth: screenWidth,
                  ),
                  SizedBox(height: 15),
                  // Phone Number
                  _buildRoundedTextField(
                    keyBoardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        ref.read(errorProvider.notifier).state =
                            'please enter your Phone Number ';
                        return ref.read(errorProvider);
                      }
                      if (!GetUtils.isPhoneNumber(value)) {
                        ref.read(errorProvider.notifier).state =
                            'please enter a valid Phone Number ';
                        return ref.read(errorProvider);
                      }
                      ref.read(errorProvider.notifier).state = null;
                      return null;
                    },
                    screenHeight: screenHeight,
                    controller: phoneNumberController,
                    label: "Phone Number",
                    icon: Icons.email_outlined,
                    isPassword: false,
                    screenWidth: screenWidth,
                  ),
                  SizedBox(height: 15),
                  // Username field
                  _buildRoundedTextField(
                    keyBoardType: TextInputType.emailAddress,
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
                  SizedBox(height: 15),

                  // Password field
                  _buildRoundedTextField(
                    keyBoardType: TextInputType.visiblePassword,
                    validator: (value) {
                      if (value == null) {
                        ref.read(errorProvider.notifier).state =
                            'please enter your password';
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
                  SizedBox(height: 15),
                  // Confirm password field
                  _buildRoundedTextField(
                    keyBoardType: TextInputType.visiblePassword,
                    validator: (value) {
                      if (value == null) {
                        ref.read(errorProvider.notifier).state =
                            'please enter your password';
                        return ref.read(errorProvider);
                      }
                      ref.read(errorProvider.notifier).state = null;
                      return null;
                    },
                    screenHeight: screenHeight,
                    controller: confirmPasswordController,
                    label: "Confirm Password",
                    icon: Icons.password_outlined,
                    isPassword: true,
                    screenWidth: screenWidth,
                  ),

                  // Forget password
                  SizedBox(height: screenHeight * 0.1),
                  InkWell(
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        String email = emailController.text.trim();
                        String password = passwordController.text.trim();
                        String name = nameController.text.trim();
                        String phoneNumber = phoneNumberController.text.trim();
                        context.go('/login');
                      }
                    },
                    child: Container(
                      width: screenWidth * 0.8,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.secondary,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      height: screenHeight * 0.06,
                      child: Center(
                        child: Text(
                          'Sign Up',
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
                        context.go('/login');
                      },
                      child: Text(
                        "Already Have An Account?",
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
      width: screenWidth * 0.9,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.white70, Colors.white30]),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: [
          SizedBox(width: 20),
          Icon(icon, color: Theme.of(context).colorScheme.secondary, size: 40),
          SizedBox(width: 20),
          Expanded(
            child: TextFormField(
              controller: controller,
              obscureText: isPassword && obscureText,
              style: GoogleFonts.poppins(
                textStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              cursorColor: Colors.black,
              onChanged: clearErrorOnInput, // Clear error when input changes
              decoration: InputDecoration(
                errorText: errorText, // Display error inside the field
                errorStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(color: Colors.black),
                ),
                hintText: label,
                hintStyle: GoogleFonts.poppins(
                  textStyle: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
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
