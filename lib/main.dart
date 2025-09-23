import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/router/router.dart';
import 'package:responsive_online_shopping_uil/theme/constants/theme.dart';
import 'package:responsive_online_shopping_uil/theme/controller/theme_controller.dart';

void main() {
  setUp();
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  // theme controller provider

  Widget build(BuildContext context, WidgetRef ref) {
    final themeProviderController = ref.watch(themeProvider);
    return MaterialApp.router(
      themeMode: themeProviderController.value,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
