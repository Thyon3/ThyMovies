import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_online_shopping_uil/widgets/filter_product.dart';
import 'package:responsive_online_shopping_uil/widgets/product_grid.dart';

class AllProducts extends ConsumerWidget {
  const AllProducts({super.key});

  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.go('/mainScreen');
          },
          icon: Icon(Icons.arrow_back_ios, size: 25),
        ),
        title: Text(
          'All Products',
          style: GoogleFonts.poppins(
            textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.w400),
          ),
        ),
        titleSpacing: 12,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 25)),
          IconButton(
            onPressed: () {
              FilterProduct.show(context, ref);
            },
            icon: Icon(Icons.filter_list),
          ),
        ],
      ),
      body: SingleChildScrollView(child: ProductGrid()),
    );
  }
}
