import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:readmore/readmore.dart';
import 'package:responsive_online_shopping_uil/controller/cart_controller.dart';
import 'package:responsive_online_shopping_uil/models/product.dart';
import 'package:responsive_online_shopping_uil/widgets/caregory_chips.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    String base64String = product.imageUrl.split(',').last;
    // Decode the Base64 string to bytes
    Uint8List bytes = base64Decode(base64String);
    final screenHeight = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10, top: 20, right: 10),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back_ios, size: 25),
                    ),
                    SizedBox(width: 20),
                    Text(
                      product.name,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        size: 30,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusDirectional.circular(12),
                    child: Image.memory(
                      bytes,
                      fit: BoxFit.cover,
                      height: screenHeight * 0.3,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Text('Error loading image');
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: MediaQuery.sizeOf(context).width * 0.06,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Text(
                          product.category,
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: MediaQuery.sizeOf(context).width * 0.04,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    Text(
                      '\$${product.price.toString()}',
                      style: GoogleFonts.nunitoSans(
                        textStyle: TextStyle(
                          fontSize: MediaQuery.sizeOf(context).width * 0.08,
                          fontWeight: FontWeight.w900,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              product.sizes == null
                  ? Text("You don't have sizes to chose from")
                  : Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select Your Size',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: MediaQuery.sizeOf(context).width * 0.04,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          width: MediaQuery.sizeOf(context).width,
                          height: MediaQuery.sizeOf(context).height * 0.04,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: product.sizes!.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () {
                                  ref
                                      .watch(currentIdnexProvider.notifier)
                                      .state = index;
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeOut,

                                  margin: EdgeInsets.only(
                                    left:
                                        index == 0
                                            ? MediaQuery.sizeOf(context).width *
                                                0.1
                                            : MediaQuery.sizeOf(context).width *
                                                0.03,
                                  ),
                                  child: ChoiceChip(
                                    label: Text(
                                      textAlign: TextAlign.center,
                                      product.sizes![index],
                                      style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              ref.watch(currentIdnexProvider) ==
                                                      index
                                                  ? Colors.white
                                                  : Colors.black,
                                        ),
                                      ),
                                    ),
                                    selected:
                                        ref.watch(currentIdnexProvider) ==
                                        index,
                                    selectedColor:
                                        Theme.of(context).colorScheme.primary,
                                    backgroundColor:
                                        isDark
                                            ? Colors.grey[300]
                                            : Colors.grey[300],
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation:
                                        index == ref.watch(currentIndexProvider)
                                            ? 2
                                            : 0,
                                    onSelected: (value) {
                                      value
                                          ? ref
                                              .watch(
                                                currentIdnexProvider.notifier,
                                              )
                                              .state = index
                                          : ref
                                              .watch(
                                                currentIdnexProvider.notifier,
                                              )
                                              .state = ref.watch(
                                            currentIdnexProvider,
                                          );
                                    },
                                    side: BorderSide(color: Colors.transparent),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text(
                  textAlign: TextAlign.start,
                  'Description',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: MediaQuery.sizeOf(context).width * 0.04,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 6),
                child: ReadMoreText(
                  product.description,
                  trimLines: 3, // Show 3 lines before truncating
                  colorClickableText: Theme.of(context).primaryColor,
                  trimMode: TrimMode.Line,
                  trimCollapsedText: 'Show more',
                  trimExpandedText: 'Show less',
                  style: GoogleFonts.lato(textStyle: TextStyle(fontSize: 18)),
                  moreStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                  lessStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 10, bottom: 30),
        child: Row(
          children: [
            InkWell(
              onTap: () {
                ref.watch(cartProvider.notifier).addToCart(product);
                context.go('/cartScreen');
              },
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.4,
                height: MediaQuery.sizeOf(context).height * 0.05,

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white,
                      Theme.of(context).colorScheme.tertiary,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    'Add To Cart',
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
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.all(15),
              child: InkWell(
                onTap: () {},
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 0.4,
                  height: MediaQuery.sizeOf(context).height * 0.05,

                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.secondary,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Center(
                    child: Text(
                      'Buy Now',
                      style: GoogleFonts.lato(
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final currentIndexProvider = StateProvider<int>((ref) {
  return 0;
});
