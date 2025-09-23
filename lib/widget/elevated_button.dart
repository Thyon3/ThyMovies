import 'package:flutter/material.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class CustomElevatedButton extends StatelessWidget {
  CustomElevatedButton({
    this.isloading = false,
    super.key,
    required this.label,
    required this.onpressed,
  });
  final String label;
  final bool isloading;
  VoidCallback onpressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onpressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,

        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.sizeOf(context).width * 0.32,
          vertical: MediaQuery.sizeOf(context).height * 0.007,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

        elevation: 5,
      ),

      child:
          isloading
              ? CircularProgressIndicator()
              : Text(
                label,
                style: appTextStyle.copyWith(
                  color: Colors.white,
                  fontSize: MediaQuery.sizeOf(context).width * 0.06,
                ),
              ),
    );
  }
}
