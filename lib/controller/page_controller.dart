import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/view/home_screen.dart';
import 'package:responsive_online_shopping_uil/view/profile_screen.dart';
import 'package:responsive_online_shopping_uil/view/shopping_screen.dart';
import 'package:responsive_online_shopping_uil/view/wishlist_screen.dart';

final pageControllerProvider = StateProvider<List<Widget>>((ref) {
  return [HomeScreen(), ShoppingScreen(), WishlistScreen(), ProfileScreen()];
});

final currentIndexProvider = StateProvider<int>((ref) {
  return 0;
});
