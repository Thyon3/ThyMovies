import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/controller/cart_controller.dart';
import 'package:responsive_online_shopping_uil/controller/favourite_controller.dart';
import 'package:responsive_online_shopping_uil/models/product.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favouriteProducts = ref.watch(favouriteProductsProvider);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            SizedBox(width: MediaQuery.sizeOf(context).height * 0.1),
            // Text(
            //   'My Wishlist',
            //   style: GoogleFonts.poppins(
            //     textStyle: TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
            //   ),
            // ),
            // Spacer(),
            // Icon(Icons.search, size: 30),
            // SizedBox(width: MediaQuery.sizeOf(context).width * 0.1),
          ],
        ),
      ),
      body: SafeArea(
        child:
            favouriteProducts.isEmpty
                ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.hourglass_empty_outlined,
                        size: 50,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.02,
                      ),
                      Text(
                        "Empty wishlist\nPlease add some Items",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
                : CustomScrollView(
                  slivers: [
                    // summary section
                    SliverToBoxAdapter(child: wishlistBanner(context, ref)),
                    // wishlist items
                    SliverPadding(
                      padding: EdgeInsets.only(left: 20, top: 30, right: 10),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final product =
                              ref.watch(favouriteProductsProvider)[index];
                          return wishListItemBuilder(context, ref, product);
                        }, childCount: favouriteProducts.length),
                      ),
                    ),
                  ],
                ),
      ),
    );
  }

  Widget wishlistBanner(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final favourites = ref.watch(favouriteProductsProvider);
    return Container(
      padding: EdgeInsets.only(left: 20, top: 20, right: 10, bottom: 20),
      decoration: BoxDecoration(color: isDark ? Colors.white : Colors.black),
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${favourites.length.toString()} Items',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.black : Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                'In Your Wishlist ',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,

                    color: isDark ? Colors.grey : Colors.white,
                  ),
                ),
              ),
            ],
          ),
          Spacer(),
          Container(
            width: MediaQuery.sizeOf(context).width * 0.4,
            height: MediaQuery.sizeOf(context).height * 0.05,

            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Center(
              child: Text(
                'Add All To Cart',
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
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

Widget wishListItemBuilder(
  BuildContext context,
  WidgetRef ref,
  Product product,
) {
  bool isDark = Theme.of(context).brightness == Brightness.dark;
  String base64String = product.imageUrl.split(',').last;
  // Decode the Base64 string to bytes
  Uint8List bytes = base64Decode(base64String);
  final screenHeight = MediaQuery.sizeOf(context).height;
  final screenWidth = MediaQuery.sizeOf(context).width;
  return Container(
    margin: EdgeInsets.only(bottom: 30),
    decoration: BoxDecoration(
      borderRadius: BorderRadiusDirectional.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1), // soft shadow
          blurRadius: 12, // how soft the shadow edge is
          spreadRadius: 2, // how far the shadow spreads
          offset: Offset(0, 6), // x=0 (centered), y=6 (slight drop)
        ),
      ],
      color: isDark ? Colors.white70 : Colors.white24,
    ),
    child: Row(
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
        SizedBox(width: 30),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product.name,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
            Text(
              product.category,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
              ),
            ),
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      color:
                          isDark
                              ? Colors.white
                              : Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ),
                SizedBox(width: MediaQuery.sizeOf(context).width * 0.14),

                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        ref.watch(cartProvider.notifier).addToCart(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('product Added to cart'),
                            duration: Duration(seconds: 2),
                            backgroundColor:
                                isDark ? Colors.white : Colors.black,
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.shopping_cart_outlined,
                        size: 30,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        ref
                            .watch(favouriteProductsProvider.notifier)
                            .removeFavouriteItem(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('product Removed form Your wishlist'),
                            duration: Duration(seconds: 2),
                            backgroundColor:
                                isDark ? Colors.white : Colors.black,
                          ),
                        );
                      },
                      icon: Icon(Icons.delete_outline_outlined, size: 30),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}
