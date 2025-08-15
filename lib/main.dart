import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/controller/theme_controller.dart';
import 'package:responsive_online_shopping_uil/routers/app_router.dart';
import 'package:responsive_online_shopping_uil/utils/constants/app_theme.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    final themeModeContorller = ref.watch(ThemeProvider);
    return MaterialApp.router(
      routerConfig: router,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeModeContorller.value,
      debugShowCheckedModeBanner: false,
    );
  }
}
