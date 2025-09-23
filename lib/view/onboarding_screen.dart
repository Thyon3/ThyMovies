import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/common/application/cache_helper.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/auth_state.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authcontroller = ref.watch(authControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text('onboarding screen')),
      body: Column(
        children: [
          Text("go to the sign up page"),
          IconButton(
            onPressed: () {
              authcontroller.setIsFirstTime();
            },
            icon: Icon(Icons.sign_language_sharp),
          ),
        ],
      ),
    );
  }
}
