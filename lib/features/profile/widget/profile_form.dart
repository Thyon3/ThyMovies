import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.05),
          buidTextField(
            context,
            'Full Name',
            Icons.person_outline,
            intialValue: '${userOne.name}',
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
          buidTextField(
            context,
            'Email',
            Icons.email_outlined,
            intialValue: '${user.email}',
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
          buidTextField(
            context,
            'Phone Number',
            Icons.phone,
            intialValue: '${user.name}',
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
        ],
      ),
    );
  }

  Widget buidTextField(
    BuildContext context,
    String label,
    IconData data, {
    String? intialValue,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      initialValue: intialValue,

      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(
          textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),

        prefixIcon: Icon(
          data,
          color: Theme.of(context).colorScheme.primary,
          size: 30,
        ),

        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: isDark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
