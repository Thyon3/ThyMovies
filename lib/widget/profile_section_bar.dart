import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileSectionBar extends ConsumerWidget {
  const ProfileSectionBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TabBar(
      tabs: [Icon(Icons.abc), Icon(Icons.abc), Icon(Icons.abc)],
      controller: TabController(length: 3, vsync: AnimatedGridState()),
    );
  }
}
