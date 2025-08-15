import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextfield extends ConsumerWidget {
  const CustomTextfield({
    super.key,
    required this.label,
    this.prefixIcon,
    this.keyBoardType = TextInputType.text,
    required this.isPassword,
    this.controller,
    this.validator,
    this.onChanged,
  });
  final String label;
  final IconData? prefixIcon;
  final TextInputType? keyBoardType;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  Widget build(BuildContext context, WidgetRef ref) {
    final obcureText = ref.watch(obscureTextProvider);
    final isObscured = ref.watch(obscureTextProvider.notifier);
    return TextFormField(
      controller: controller,
      validator: validator,
      onChanged: onChanged,
      obscureText: isPassword && obcureText,
      style: GoogleFonts.poppins(
        textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
      decoration: InputDecoration(
        hintText: label,
        hintStyle: GoogleFonts.poppins(
          textStyle: TextStyle(color: Colors.white, fontSize: 15),
        ),
        prefixIcon: Icon(
          prefixIcon,
          color: Theme.of(context).colorScheme.primary,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.tertiary,
            width: 0.2,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.secondary,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        suffixIcon:
            isPassword
                ? IconButton(
                  onPressed: () {
                    isObscured.state = !obcureText;
                  },
                  icon: Icon(
                    obcureText ? Icons.visibility : Icons.visibility_off,
                  ),
                )
                : null,
      ),
    );
  }
}

final obscureTextProvider = StateProvider<bool>((ref) {
  return true;
});
