import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/controller/favourite_controller.dart';
import 'package:responsive_online_shopping_uil/models/product.dart';
import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/view/product_detail_screen.dart';

class GridCard extends ConsumerWidget {
  GridCard({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenWidht = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    String base64String = product.imageUrl.split(',').last;
    // Decode the Base64 string to bytes
    Uint8List bytes = base64Decode(base64String);
    return Container(
      constraints: BoxConstraints(
        maxWidth: screenWidht * 0.9,
        maxHeight: screenHeight,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => ProductDetailScreen(product: product),
                    ),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadiusDirectional.circular(12),
                  child: Image.memory(
                    bytes,
                    fit: BoxFit.cover,
                    height: screenHeight * 0.15,
                    errorBuilder: (context, error, stackTrace) {
                      return Text('Error loading image');
                    },
                  ),
                ),
              ),
              Positioned(
                left: 5,
                top: 12,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.tertiary,
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Colors.white10, Colors.white],
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      if (ref
                          .watch(favouriteProductsProvider)
                          .contains(product)) {
                        ref
                            .watch(favouriteProductsProvider.notifier)
                            .removeFavouriteItem(product);
                      } else {
                        ref
                            .watch(favouriteProductsProvider.notifier)
                            .addToFavourite(product);
                      }
                    },
                    child:
                        ref.watch(favouriteProductsProvider).contains(product)
                            ? Icon(Icons.star, size: 30, color: Colors.red)
                            : Icon(
                              Icons.star_border,
                              size: 30,
                              color: Colors.black,
                            ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 30),

          Text(
            product.name,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ),
          Text(
            product.category,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ),
          Row(
            children: [
              Text(
                "\$${product.price}",
                style: GoogleFonts.robotoCondensed(
                  textStyle: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: Theme.of(context).colorScheme.primary,
                    letterSpacing: 2,
                  ),
                ),
              ),
              SizedBox(width: 7),
              Text(
                "\$${product.price}",
                style: GoogleFonts.robotoCondensed(
                  textStyle: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.secondary,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: Colors.red,
                    decorationThickness: 2,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
