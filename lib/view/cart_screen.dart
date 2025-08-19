import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/controller/cart_controller.dart';
import 'package:responsive_online_shopping_uil/models/cart_item.dart';
import 'package:responsive_online_shopping_uil/models/product.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<CartItem> cartItems = ref.watch(cartProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.go('/mainScreen');
          },
          icon: Icon(Icons.arrow_back_ios_new, size: 25),
        ),
        title: Text(
          'My Cart',
          style: GoogleFonts.poppins(
            textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              _showCartDeleteAllConfirmation(context, ref);
            },
            icon: Icon(
              Icons.delete,
              size: 30,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
      body:
          cartItems.isEmpty
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Icon(
                      Icons.add_shopping_cart_outlined,
                      size: MediaQuery.sizeOf(context).width * 0.3,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    Text(
                      "Empty Cart ",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              )
              : ListView.builder(
                padding: EdgeInsets.only(
                  top: 50,
                  left: 30,
                  right: 15,
                  bottom: 50,
                ),
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  String base64String = item.product.imageUrl.split(',').last;
                  // Decode the Base64 string to bytes
                  Uint8List bytes = base64Decode(base64String);
                  final screenHeight = MediaQuery.sizeOf(context).height;
                  final screenWidth = MediaQuery.sizeOf(context).width;
                  final isDark =
                      Theme.of(context).brightness == Brightness.dark;
                  return Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                    ),
                    margin: EdgeInsets.only(bottom: 20),
                    child: Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.memory(
                              bytes,
                              fit: BoxFit.cover,
                              height: screenHeight * 0.14,
                              width: screenWidth * 0.3,
                              errorBuilder: (context, error, stackTrace) {
                                return Text('Error loading image');
                              },
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        item.product.name,
                                        style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Spacer(),
                                      IconButton(
                                        onPressed: () {
                                          _showCartDeleteConfirmation(
                                            context,
                                            item,
                                            ref,
                                          );
                                        },
                                        icon: Icon(
                                          Icons.delete,
                                          size: 25,
                                          color: Colors.red,
                                        ),
                                      ),
                                    ],
                                  ),

                                  Row(
                                    children: [
                                      Text(
                                        '\$${item.product.price.toString()}',
                                        style: GoogleFonts.nunitoSans(
                                          textStyle: TextStyle(
                                            fontSize: 25,
                                            fontWeight: FontWeight.w600,
                                            color:
                                                Theme.of(
                                                  context,
                                                ).colorScheme.secondary,
                                          ),
                                        ),
                                      ),
                                      Spacer(),
                                      Container(
                                        decoration: BoxDecoration(
                                          color:
                                              isDark
                                                  ? Colors.red.withAlpha(50)
                                                  : Colors.red.withAlpha(78),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            IconButton(
                                              onPressed: () {
                                                ref
                                                    .watch(
                                                      cartProvider.notifier,
                                                    )
                                                    .addQuantity(item);
                                              },
                                              icon: Icon(
                                                Icons.add,
                                                color:
                                                    isDark
                                                        ? Colors.white
                                                        : Colors.black,
                                              ),
                                            ),
                                            Text(
                                              item.quantity.toString(),
                                              style: GoogleFonts.poppins(
                                                textStyle: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w800,
                                                  color:
                                                      isDark
                                                          ? Colors.white
                                                          : Colors.black,
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: () {
                                                ref
                                                    .watch(
                                                      cartProvider.notifier,
                                                    )
                                                    .removeQuantity(item);
                                              },
                                              icon: Icon(
                                                Icons.remove,
                                                color:
                                                    isDark
                                                        ? Colors.white
                                                        : Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      // bottomNavigationBar: _buildCartSummary(context, ref),
    );
  }

  void _showCartDeleteConfirmation(
    BuildContext context,
    CartItem cartItem,
    WidgetRef ref,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        final isDark =
            Theme.of(context).colorScheme.brightness == Brightness.dark;
        return AlertDialog(
          contentPadding: EdgeInsets.all(24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          content: Container(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.withAlpha(78),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.delete, size: 25),
                ),
                SizedBox(height: 5),
                Text(
                  'Remove Item',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Are You sure You want to remove this item from your cart',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Container(
                        height: 40,
                        width: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[500]!),
                        ),
                        child: Center(
                          child: Text(
                            'cancel',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () {
                        ref
                            .watch(cartProvider.notifier)
                            .removeCartItem(cartItem);
                      },
                      child: Container(
                        height: 40,
                        width: 150,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,

                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[500]!),
                        ),
                        child: Center(
                          child: Text(
                            'Remove',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCartDeleteAllConfirmation(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) {
        final isDark =
            Theme.of(context).colorScheme.brightness == Brightness.dark;
        return AlertDialog(
          contentPadding: EdgeInsets.all(24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          content: Container(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.withAlpha(78),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.delete, size: 25),
                ),
                SizedBox(height: 5),
                Text(
                  'Clear Your Cart? ',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Are You sure You want to remove all the itmes in Your cart',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Container(
                        height: 40,
                        width: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[500]!),
                        ),
                        child: Center(
                          child: Text(
                            'cancel',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () {
                        ref.watch(cartProvider.notifier).clearCart();
                      },
                      child: Container(
                        height: 40,
                        width: 150,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,

                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey[500]!),
                        ),
                        child: Center(
                          child: Text(
                            'Remove All',
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCartSummary(BuildContext context, WidgetRef ref) {
    final items = ref.watch(cartProvider);
    double totalPrice = 0;
    for (final item in items) {
      totalPrice += item.product.price;
    }
    return Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).scaffoldBackgroundColor,
      ),
      child: Column(
        children: [
          SizedBox(height: 50),
          Row(
            children: [
              Text(
                'Total (${items.length.toString()} Items )',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Spacer(),
              Text(
                '\$${totalPrice}',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          InkWell(
            onTap: () {},
            child: Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Center(
                child: Text(
                  'Proceed To Checkout',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
