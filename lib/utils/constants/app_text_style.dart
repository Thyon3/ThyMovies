import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle {
  static TextStyle headline(BuildContext context) => GoogleFonts.poppins(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.055,
      fontWeight: FontWeight.w600,
    ),
  );
  static TextStyle headlineLarge(BuildContext context) => GoogleFonts.poppins(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.07,
      fontWeight: FontWeight.w500,
    ),
  );
  static TextStyle headlineMedium(BuildContext context) => GoogleFonts.poppins(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.055,
      fontWeight: FontWeight.w600,
    ),
  );
  static TextStyle headlineSmall(BuildContext context) => GoogleFonts.poppins(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.045,
      fontWeight: FontWeight.w400,
    ),
  );
  static TextStyle bodyLarge(BuildContext context) => GoogleFonts.roboto(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.045,
      fontWeight: FontWeight.w400,
    ),
  );
  static TextStyle bodyMedium(BuildContext context) => GoogleFonts.roboto(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.035,
      fontWeight: FontWeight.w300,
    ),
  );
  static TextStyle bodySmall(BuildContext context) => GoogleFonts.roboto(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.025,
      fontWeight: FontWeight.bold,
    ),
  );
  static TextStyle labelLarge(BuildContext context) => GoogleFonts.poppins(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.05,
      fontWeight: FontWeight.w600,
    ),
  );
  static TextStyle labelMedium(BuildContext context) => GoogleFonts.poppins(
    textStyle: TextStyle(
      fontSize: MediaQuery.sizeOf(context).width * 0.05,
      fontWeight: FontWeight.w400,
    ),
  );
}
