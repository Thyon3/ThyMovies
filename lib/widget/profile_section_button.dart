import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class ProfileSectionButton extends StatelessWidget {
  const ProfileSectionButton({
    super.key,
    required this.label,
    required this.onTap,
  });
  final void Function() onTap;
  final String label;
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).height;
    final bool isDark =
        Theme.of(context).colorScheme.brightness == Brightness.dark;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor:
            isDark ? Colors.grey[900]! : Colors.white.withAlpha(10),
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.043),
      ),
      onPressed: onTap,
      child: Text(
        label,
        style: appTextStyle.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: isDark ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}
