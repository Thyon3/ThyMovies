import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class HomeScreenSearchFiled extends StatelessWidget {
  HomeScreenSearchFiled({super.key, required this.searchController});
  final TextEditingController searchController;

  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: searchController,
      style: GoogleFonts.poppins(
        textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
      ),
      decoration: InputDecoration(
        hintText: 'Search anything...',
        hintStyle: GoogleFonts.poppins(
          textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        prefixIcon: Icon(Iconsax.search_status, size: 30),
        suffixIcon: Icon(Icons.tune, size: 30),
        filled: true,
        fillColor: isDark ? Colors.grey[800] : Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: isDark ? Colors.grey[100]! : Colors.grey[500]!,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.secondary,
            width: 1,
          ),
        ),
      ),
    );
  }
}
