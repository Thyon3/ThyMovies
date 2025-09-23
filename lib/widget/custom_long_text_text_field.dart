import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class CustomLongTextTextField extends StatelessWidget {
  const CustomLongTextTextField({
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
      minLines: 8,
      maxLines: 14,
      cursorColor: isDark ? Colors.white : Colors.black,
      controller: controller,
      style: appTextStyle.copyWith(
        fontSize: MediaQuery.sizeOf(context).width * 0.04,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        hintText: label,
        hintStyle: appTextStyle.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w400,
        ),
        border: OutlineInputBorder(
          gapPadding: 4,
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: isDark ? Colors.white : Colors.black,

            strokeAlign: 1,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: isDark ? Colors.grey[700]! : Colors.black38,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: isDark ? Colors.grey[500]! : Colors.black54,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        prefixIcon: Icon(
          prefixIcon,
          size: 30,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
