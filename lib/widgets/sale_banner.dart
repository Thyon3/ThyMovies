import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/view/main_screen.dart';

class SaleBanner extends StatelessWidget {
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: MediaQuery.sizeOf(context).width,
      height: MediaQuery.sizeOf(context).height * 0.15,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.secondary,
            Theme.of(context).colorScheme.tertiary,
          ],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Get Your',
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: MediaQuery.sizeOf(context).width * 0.05,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.black : Colors.white,
                    letterSpacing: 1.8,
                  ),
                ),
              ),
              Text(
                'Special Sell',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: MediaQuery.sizeOf(context).width * 0.07,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.black : Colors.white,
                    // letterSpacing: 1.8,
                  ),
                ),
              ),
              Text.rich(
                TextSpan(
                  text: 'Up to ',
                  style: GoogleFonts.lato(
                    textStyle: TextStyle(
                      fontSize: MediaQuery.sizeOf(context).width * 0.05,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.black : Colors.white,
                      letterSpacing: 1.8,
                    ),
                  ),
                  children: [
                    TextSpan(
                      text: '40%',
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(
                          fontSize: MediaQuery.sizeOf(context).width * 0.05,
                          fontWeight: FontWeight.w900,
                          color: Colors.green,
                          letterSpacing: 1.8,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Spacer(),
          Container(
            width: MediaQuery.sizeOf(context).width * 0.3,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: InkWell(
                onTap: () {
                  context.go('/shoppingScreen');
                },
                child: Text(
                  'Shop Now',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
