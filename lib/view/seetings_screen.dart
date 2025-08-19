import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/controller/theme_controller.dart';

class SettingsScreen extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, size: 30),
          onPressed: () {
            context.go('/profileScreen');
          },
        ),
        title: Text(
          'Settings',
          style: GoogleFonts.poppins(
            textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(left: 20, top: 20, right: 10, bottom: 20),
          child: Column(
            children: [
              buildSettinComponents(context, 'Appearance', [
                buildApperanceSection(context, ref),
              ]),
              SizedBox(height: 10),
              buildSettinComponents(context, 'Notifications', [
                buildNotificationsSection(
                  context,
                  ref,
                  'Push Notifications',
                  'Recieve push notifications about orders and promotions',
                ),
                buildNotificationsSection(
                  context,
                  ref,
                  'Email Notifications',
                  'Recieve Email Messages about orders and promotions',
                ),
              ]),
              SizedBox(height: 10),
              buildSettinComponents(context, 'Privacy', [
                buildPrivacuPolicySection(
                  context,
                  Icons.privacy_tip_outlined,
                  'Privacy Policy',
                  'View our privacy policy',
                ),
                buildPrivacuPolicySection(
                  context,
                  Icons.description_outlined,
                  'Terms of service ',
                  'Read the detail of our awesome company ',
                ),
              ]),
              SizedBox(height: 10),
              buildSettinComponents(context, 'About', [
                buildPrivacuPolicySection(
                  context,
                  Icons.info_outline,
                  'App Version ',
                  '1.0.0',
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
  // function to build the components of the seeting screen

  Widget buildSettinComponents(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 5, right: 10, top: 10, bottom: 10),
          child: Text(
            title,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w400,
                color: isDark ? Colors.white30 : Colors.black54,
              ),
            ),
          ),
        ),

        ...children,
      ],
    );
  }

  Widget buildApperanceSection(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.black87 : Colors.white70,
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1), // soft shadow
        //     blurRadius: 12, // how soft the shadow edge is
        //     spreadRadius: 2, // how far the shadow spreads
        //     offset: Offset(0, 6), // x=0 (centered), y=6 (slight drop)
        //   ),
        // ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.only(
          top: 10,
          left: 20,
          right: 10,
          bottom: 10,
        ),
        leading:
            isDark
                ? Icon(
                  Icons.sunny,
                  color: Theme.of(context).colorScheme.primary,
                  size: 30,
                )
                : Icon(
                  Iconsax.moon5,
                  color: Theme.of(context).colorScheme.primary,
                  size: 30,
                ),
        title:
            isDark
                ? Text(
                  'Light Mode',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                )
                : Text(
                  'Night Mode',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 20,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
        trailing: Switch.adaptive(
          value: isDark,
          onChanged: (value) {
            ref.watch(ThemeProvider.notifier).toggleTheme();
          },
          activeColor: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  Widget buildNotificationsSection(
    BuildContext context,
    WidgetRef ref,
    String title,
    String subtitle,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.black87 : Colors.white70,
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1), // soft shadow
        //     blurRadius: 12, // how soft the shadow edge is
        //     spreadRadius: 2, // how far the shadow spreads
        //     offset: Offset(0, 6), // x=0 (centered), y=6 (slight drop)
        //   ),
        // ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.only(
          top: 10,
          left: 20,
          right: 10,
          bottom: 10,
        ),

        title: Text(
          title,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: 20,
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        subtitle: Text(
          textAlign: TextAlign.justify,
          subtitle,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
        ),

        trailing: Switch.adaptive(
          value: ref.watch(pushNotificationsProvider),
          onChanged: (value) {
            ref.watch(pushNotificationsProvider.notifier).state =
                !ref.watch(pushNotificationsProvider);
          },
          activeColor: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  Widget buildPrivacuPolicySection(
    BuildContext context,
    IconData iconData,
    String title,
    String subtitle,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.black87 : Colors.white70,
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1), // soft shadow
        //     blurRadius: 12, // how soft the shadow edge is
        //     spreadRadius: 2, // how far the shadow spreads
        //     offset: Offset(0, 6), // x=0 (centered), y=6 (slight drop)
        //   ),
        // ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.only(
          top: 10,
          left: 20,
          right: 10,
          bottom: 10,
        ),
        leading: Icon(
          iconData,
          size: 30,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: 20,
              color: isDark ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        subtitle: Text(
          textAlign: TextAlign.justify,
          subtitle,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          ),
        ),
        trailing: Icon(Icons.chevron_right, size: 25),
      ),
    );
  }
}

final pushNotificationsProvider = StateProvider<bool>((ref) {
  return false;
});
