import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddBookLabel extends StatelessWidget {
  const AddBookLabel({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;
    return Text(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      label,
      style: GoogleFonts.lato(
        textStyle: TextStyle(
          fontSize: screenWidth * 0.05,
          fontWeight: FontWeight.w800,
          color:
              isDark
                  ? Colors.white.withAlpha(120)
                  : Colors.black.withAlpha(170),
        ),
      ),
    );
  }
}
