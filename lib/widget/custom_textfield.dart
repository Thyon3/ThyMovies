import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class CustomTextfield extends ConsumerWidget {
  const CustomTextfield({
    super.key,
    required this.label,
    required this.isPassowrd,
    this.controller,
    this.validator,
    this.keyboardType,
    this.prefixIcon,
    this.onChanged,
  });
  final String label;
  final IconData? prefixIcon;
  final bool isPassowrd;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final obscurePassword = ref.watch(obscurePasswordProvider);
    final obscurePasswordChange = ref.watch(obscurePasswordProvider.notifier);
    return TextFormField(
      cursorColor: isDark ? Colors.white : Colors.black,
      obscureText: isPassowrd ? obscurePassword : false,
      controller: controller,
      style: appTextStyle.copyWith(
        fontSize: MediaQuery.sizeOf(context).width * 0.04,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        hintText: label,
        hintStyle: appTextStyle.copyWith(
          fontSize: MediaQuery.sizeOf(context).width * 0.034,
          // fontWeight: FontWeight.w400,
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
        suffixIcon:
            isPassowrd
                ? IconButton(
                  onPressed: () {
                    obscurePasswordChange.state = !obscurePassword;
                  },
                  icon: Icon(
                    obscurePassword ? Icons.visibility_off : Icons.visibility,
                    size: 25,
                  ),
                )
                : null,
      ),
    );
  }
}

final obscurePasswordProvider = StateProvider<bool>((ref) {
  return false;
});
