import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/models/product.dart';

class FavouriteNotifier extends StateNotifier<List<Product>> {
  FavouriteNotifier() : super([]);
  // add to cart
  void addToFavourite(Product product) {
    state = [...state, product];
  }

  void removeFavouriteItem(Product product) {
    state = [...state.where((item) => item != product)];
  }

  void clearFavouriteItems() {
    state = [];
  }
}

final favouriteProductsProvider =
    StateNotifierProvider<FavouriteNotifier, List<Product>>((ref) {
      return FavouriteNotifier();
    });
