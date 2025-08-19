import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:responsive_online_shopping_uil/models/cart_item.dart';
import 'package:responsive_online_shopping_uil/models/product.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);
  // add to cart
  void addToCart(Product product) {
    // add the quantity if the item already exists
    List<CartItem> cartItems = state;
    final isthere = cartItems.firstWhereOrNull((element) {
      return element.product == product;
    });

    if (isthere != null) {
      List<CartItem> updatedCart = [...state];
      int index = updatedCart.indexOf(isthere);
      updatedCart[index].quantity = updatedCart[index].quantity! + 1;
      state = updatedCart;
      return;
    }
    // create a new cart item if it doesn't exist

    final CartItem newCartItem = CartItem(product: product);
    state = [...state, newCartItem];
  }

  void removeCartItem(CartItem cartItem) {
    state = [...state.where((item) => item != cartItem)];
  }

  void addQuantity(CartItem cartItem) {
    List<CartItem> updatedCart = [...state];
    int index = updatedCart.indexOf(cartItem);
    updatedCart[index].quantity = updatedCart[index].quantity! + 1;
    state = updatedCart;
  }

  void removeQuantity(CartItem cartItem) {
    List<CartItem> updatedCart = [...state];
    int index = updatedCart.indexOf(cartItem);
    if (updatedCart[index].quantity == 1) {
      removeCartItem(cartItem);
      return;
    }
    updatedCart[index].quantity = updatedCart[index].quantity! - 1;
    state = updatedCart;
  }

  void clearCart() {
    state = [];
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});
