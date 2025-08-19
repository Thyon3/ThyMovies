import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/controller/page_controller.dart';
import 'package:responsive_online_shopping_uil/models/user.dart';

class CaregoryChips extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: MediaQuery.sizeOf(context).width,
      height: MediaQuery.sizeOf(context).height * 0.04,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: category.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              ref.watch(currentIdnexProvider.notifier).state = index;
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,

              margin: EdgeInsets.only(
                left:
                    index == 0
                        ? MediaQuery.sizeOf(context).width * 0.1
                        : MediaQuery.sizeOf(context).width * 0.03,
              ),
              child: ChoiceChip(
                label: Text(
                  textAlign: TextAlign.center,
                  category[index],
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color:
                          ref.watch(currentIdnexProvider) == index
                              ? Colors.white
                              : Colors.black,
                    ),
                  ),
                ),
                selected: ref.watch(currentIdnexProvider) == index,
                selectedColor: Theme.of(context).colorScheme.primary,
                backgroundColor: isDark ? Colors.grey[300] : Colors.grey[300],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: index == ref.watch(currentIndexProvider) ? 2 : 0,
                onSelected: (value) {
                  value
                      ? ref.watch(currentIdnexProvider.notifier).state = index
                      : ref.watch(currentIdnexProvider.notifier).state = ref
                          .watch(currentIdnexProvider);
                },
                side: BorderSide(color: Colors.transparent),
              ),
            ),
          );
        },
      ),
    );
  }
}

final currentIdnexProvider = StateProvider<int>((ref) {
  return 0;
});
