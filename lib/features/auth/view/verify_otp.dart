import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';
import 'package:responsive_online_shopping_uil/features/auth/verifyOpt/controllers/verify_otp_controller.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';
import 'package:responsive_online_shopping_uil/theme/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/widget/custom_textfield.dart';
import 'package:responsive_online_shopping_uil/widget/elevated_button.dart';

class VerifyOtp extends ConsumerStatefulWidget {
  const VerifyOtp({super.key, required this.email});
  final String email;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _VerifyOtpState();
  }
}

class _VerifyOtpState extends ConsumerState<VerifyOtp> {
  final TextEditingController _verifyOtp = TextEditingController();
  void init() {
    super.initState();
  }

  void dispose() {
    super.dispose();
    _verifyOtp.dispose();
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
                'verify confiramtion code ',
                style: appTextStyle.copyWith(
                  fontSize: screenWidth * 0.05,
                  fontWeight: FontWeight.w600,
                  color:
                      isDark
                          ? Colors.white54
                          : const Color.fromARGB(167, 0, 0, 0),
                ),
              ),
              SizedBox(height: 5),
              Container(
                margin: EdgeInsets.only(left: 20),
                child: Text(
                  'Please enter the 4 digit code that has been sent to your email',
                  style: appTextStyle.copyWith(
                    fontSize: screenWidth * 0.035,
                    fontWeight: FontWeight.w400,
                    color:
                        isDark
                            ? Colors.white54
                            : const Color.fromARGB(167, 0, 0, 0),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.03),
              Center(
                child: Container(
                  width: screenWidth * 0.5,
                  child: CustomTextfield(
                    label: '****',
                    isPassowrd: false,
                    controller: _verifyOtp,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.001),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      ref
                          .watch(verifyOtpControllerProvider.notifier)
                          .verifyOtp(
                            email: widget.email,
                            context: context,
                            otp: _verifyOtp.text,
                          );
                      // showConfirmationDialog(context);
                    },
                    child:
                        ref.watch(verifyOtpControllerProvider).isLoading
                            ? SpinKitThreeBounce(size: 30, color: Colors.green)
                            : Text(
                              'verify otp',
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
                'now you can reset your password',
                style: appTextStyle.copyWith(
                  fontSize: MediaQuery.sizeOf(context).width * 0.04,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  context.go('/resetPassword');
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
