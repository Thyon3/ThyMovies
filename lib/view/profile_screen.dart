import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/controller/auth_controller.dart';
import 'package:responsive_online_shopping_uil/models/user.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Account',
          style: GoogleFonts.poppins(
            textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: IconButton(
              icon: Icon(Icons.settings, size: 30),
              onPressed: () {
                context.go('/settingsScreen');
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileSection(context),
            SizedBox(height: 20),
            _profileOptions(context, ref),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: isDark ? Colors.black87 : Colors.grey[100]!,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          SizedBox(height: 20),
          CircleAvatar(
            radius: MediaQuery.sizeOf(context).width * 0.14,
            backgroundImage: AssetImage('assets/images/image.png'),
          ),
          SizedBox(height: 5),
          Text(
            '${user.name}',
            style: GoogleFonts.poppins(
              textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            '${user.email}',
            style: GoogleFonts.poppins(
              textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
          ),
          SizedBox(height: 20),
          InkWell(
            onTap: () {},
            child: Container(
              width: MediaQuery.sizeOf(context).width * 0.4,
              height: 50,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(60),
              ),
              child: Center(
                child: Text(
                  'Edit Profile',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileOptions(BuildContext context, WidgetRef ref) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    List<Map<String, dynamic>> optionList = [
      {
        'leadingIcon': Icons.shopping_bag_outlined,
        'title': 'My Orders',
        'trailingIcon': Icons.arrow_right_sharp,
      },
      {
        'leadingIcon': Icons.location_city,
        'title': 'Shipping Address',

        'trailingIcon': Icons.arrow_right_sharp,
      },
      {
        'leadingIcon': Icons.help_center,
        'title': 'Help Center',
        'trailingIcon': Icons.arrow_right_sharp,
      },
      {
        'leadingIcon': Icons.logout,
        'title': 'LogOut',
        'trailingIcon': Icons.arrow_right_sharp,
      },
    ];
    return Column(
      children:
          optionList.map((item) {
            return Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.only(bottom: 10, right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: isDark ? Colors.black87 : Colors.grey[100]!,
                boxShadow: [
                  // BoxShadow(
                  //   color: Colors.black.withOpacity(0.1), // soft shadow
                  //   blurRadius: 12, // how soft the shadow edge is
                  //   spreadRadius: 2, // how far the shadow spreads
                  //   offset: Offset(0, 6), // x=0 (centered), y=6 (slight drop)
                  // ),
                ],
              ),
              child: ListTile(
                leading: Icon(
                  item['leadingIcon'],
                  color: Theme.of(context).colorScheme.primary,
                  size: 35,
                ),
                title: Text(
                  item['title'],
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                trailing: Icon(
                  item['trailingIcon'],
                  size: 40,
                  color: isDark ? Colors.white : Colors.black,
                ),
                onTap: () {
                  if (item['title'] == 'LogOut') {
                    // show a confirmation dialog and then log out
                    showConfirmationLogout(context, ref);
                  } else if (item['title'] == 'Help Center') {
                    //navigate to help cente screen
                  } else if (item['title'] == 'Shipping Address') {
                    // navigate to shipping Adress screen
                  } else if (item['title'] == 'My Orders') {
                    // navigate to My orders screen
                  }
                },
              ),
            );
          }).toList(),
    );
  }

  void showConfirmationLogout(BuildContext context, WidgetRef ref) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                backgroundColor: Colors.black87,
                radius: 40,
                child: Icon(
                  Icons.logout,
                  color: Theme.of(context).colorScheme.primary,
                  size: 30,
                ),
              ),
              SizedBox(height: 7),
              Text(
                textAlign: TextAlign.center,
                'Are you sure you want to logout? ',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: MediaQuery.sizeOf(context).width * 0.3,
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white : Colors.black,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'Cancel',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: MediaQuery.sizeOf(context).width * 0.05),
                  InkWell(
                    onTap: () {
                      ref.watch(authControllerProvider.notifier).logOut();
                      context.go('/login');
                    },
                    child: Container(
                      width: MediaQuery.sizeOf(context).width * 0.3,
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          'Logout',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
