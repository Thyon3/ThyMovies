import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/controller/page_controller.dart';

class MainScreen extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndexController = ref.watch(currentIndexProvider.notifier);
    final currentIndex = ref.watch(currentIndexProvider);
    final widgetList = ref.watch(pageControllerProvider);

    return Scaffold(
      body: widgetList[currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent, // Remove ripple wave
          highlightColor: Colors.transparent, // Remove tap highlight
        ),
        child: BottomNavigationBar(
          onTap: (value) {
            currentIndexController.state = value;
          },

          items: [
            BottomNavigationBarItem(
              icon: Icon(Iconsax.home5, size: 30),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.shopping_bag5, size: 30),
              label: 'Shopping',
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.star1, size: 30),
              label: 'Favourites',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 30),
              label: 'Profile',
            ),
          ],
          currentIndex: currentIndex,
          elevation: 4,
        ),
      ),
    );
  }
}
