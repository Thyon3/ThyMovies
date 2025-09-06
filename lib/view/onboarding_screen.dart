import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/common/application/cache_helper.dart';
import 'package:responsive_online_shopping_uil/features/auth/controllers/authentication.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authcontroller = ref.watch(authControllerProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text('onboarding screen')),
      body: IconButton(
        onPressed: () {
          authcontroller.setIsFirstTime();
        },
        icon: Icon(Icons.sign_language_sharp),
      ),
    );
  }
}
