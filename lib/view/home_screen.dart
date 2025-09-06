import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/authentication.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authController = ref.watch(authControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text('home screen')),
      body: IconButton(
        onPressed: () {
          authController.logOut();
        },
        icon: Icon(Icons.logout),
      ),
    );
  }
}
