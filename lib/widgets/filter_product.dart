import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/models/user.dart';

class FilterProduct {
  static void show(BuildContext context, WidgetRef ref) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      builder:
          (context) => Container(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Filter Products',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Spacer(),
                    IconButton(icon: Icon(Icons.close), onPressed: () {}),
                  ],
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                Text(
                  'Price Range',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Min ',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color:
                                  isDark
                                      ? Colors.grey[100]!
                                      : Colors.grey[500]!,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Min ',
                          hintStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color:
                                  isDark
                                      ? Colors.grey[100]!
                                      : Colors.grey[500]!,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
                Text(
                  'Categories',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Wrap(
                  children: List.generate(category.length, (index) {
                    return Container(
                      margin: EdgeInsets.only(left: 20, bottom: 5),
                      child: FilterChip(
                        onSelected: (selected) {
                          ref.watch(currentIndexProvider.notifier).state =
                              index;
                        },
                        label: Text(category[index]),
                        labelStyle: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            color:
                                ref.watch(currentIndexProvider) == index
                                    ? Theme.of(context).colorScheme.primary
                                    : null,
                          ),
                        ),
                        selected: index == ref.watch(currentIndexProvider),
                        selectedColor: Theme.of(
                          context,
                        ).colorScheme.primary.withOpacity(0.2),
                      ),
                    );
                  }),
                ),
                SizedBox(height: 20),
                Container(
                  margin: EdgeInsets.only(left: 10, bottom: 20),
                  width: double.infinity,
                  height: MediaQuery.sizeOf(context).height * 0.05,

                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.primary,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                    child: Text(
                      'Apply Filters',
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}

final currentIndexProvider = StateProvider<int>((ref) {
  return 0;
});
