import 'package:flutter/material.dart';
import 'package:staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:responsive_online_shopping_uil/models/product.dart';
import 'package:responsive_online_shopping_uil/widgets/grid_card.dart';

class ProductGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Estimate content height for consistent tile height
    final double imageHeight =
        MediaQuery.sizeOf(context).height *
        0.123; // Matches GridCard image height
    const double textHeight = 40; // Approx. 3 lines of text (20px each)
    const double spacing = 4; // Internal spacing in GridCard
    const double padding = 4; // Internal padding in GridCard
    final double totalContentHeight =
        imageHeight + textHeight + spacing + padding;

    return StaggeredGridView.countBuilder(
      padding: const EdgeInsets.all(16),
      crossAxisCount: 2, // 2 columns
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return GestureDetector(child: GridCard(product: product));
      },
      staggeredTileBuilder:
          (index) => StaggeredTile.count(
            1,
            totalContentHeight / 100,
          ), // Height in "grid units"
      // Fit height to content (1 column span)
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
    );
  }
}
