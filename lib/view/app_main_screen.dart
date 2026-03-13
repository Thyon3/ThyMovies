import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/view/add_book_screen.dart';
import 'package:responsive_online_shopping_uil/view/chat_screen.dart';
import 'package:responsive_online_shopping_uil/view/home_screen.dart';
import 'package:responsive_online_shopping_uil/features/profile/view/profile_screen.dart';

class AppMainScreen extends ConsumerWidget {
  final List<Widget> screens = [
    HomeScreen(),
    AddBookScreen(),
    ChatScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      bottomNavigationBar: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(100)),

        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent, // Remove ripple wave
            highlightColor: Colors.transparent, // Remove tap highlight
          ),

          child: BottomNavigationBar(
            currentIndex: ref.watch(currentStateProvider),
            fixedColor: Theme.of(context).colorScheme.primary,
            onTap: (value) {
              ref.read(currentStateProvider.notifier).state = value;
            },
            elevation: 5,
            iconSize: MediaQuery.sizeOf(context).height * 0.035,
            backgroundColor: isDark ? Colors.grey[900] : Colors.grey[200],
            showUnselectedLabels: false,

            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Icons.add_circle_outline_sharp),
                label: 'Create',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Chats'),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_2_outlined),
                label: 'profile',
              ),
            ],
          ),
        ),
      ),
      body: IndexedStack(
        index: ref.watch(currentStateProvider),
        children: screens,
      ),
    );
  }
}

final currentStateProvider = StateProvider<int>((ref) {
  return 0;
});
