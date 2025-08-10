import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/utils/app_text_style.dart';
import 'package:responsive_online_shopping_uil/utils/app_theme.dart';
import 'package:responsive_online_shopping_uil/view/splash_screen.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    final themeModeContorller = ref.watch(ThemeProvider);
    final controller = ref.watch(ThemeProvider.notifier);

    return MaterialApp(
      home: Scaffold(body: SplashScreen()),

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeModeContorller.value,
    );
  }
}
