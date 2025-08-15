import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/controller/auth_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('Home Screen')),
      body: IconButton(
        onPressed: () {
          ref.watch(authControllerProvider.notifier).logOut();
        },
        icon: Icon(Icons.face_2_rounded),
      ),
    );
  }
}
