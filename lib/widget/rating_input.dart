import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RatingInput extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    return RatingBar(
      initialRating: 0,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 5,
      ratingWidget: RatingWidget(
        full: const Icon(Icons.star, color: Colors.orange),
        half: const Icon(Icons.star_half, color: Colors.orange),
        empty: const Icon(Icons.star_outline, color: Colors.orange),
      ),
      onRatingUpdate: (value) {
        ref.watch(ratingValueProvider.notifier).state = value;
      },
    );
  }
}

final ratingValueProvider = StateProvider<double>((ref) {
  return 0;
});
