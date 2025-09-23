import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class HomeScreenCustomTextField extends StatelessWidget {
  const HomeScreenCustomTextField({
    super.key,
    required this.label,
    this.controller,
    this.validator,
    this.keyboardType,
    this.prefixIcon,
    this.onChanged,
  });
  final String label;
  final IconData? prefixIcon;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      cursorColor: isDark ? Colors.white : Colors.black,
      controller: controller,
      style: appTextStyle.copyWith(
        fontSize: MediaQuery.sizeOf(context).width * 0.04,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        hintText: label,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        hintStyle: appTextStyle.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w400,
        ),
        filled: true,
        fillColor: Colors.white,

        prefixIcon: Icon(
          prefixIcon,
          size: 30,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
