import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path/path.dart';
import 'package:responsive_online_shopping_uil/features/profile/controller/get_profile.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';

class ProfileForm extends ConsumerStatefulWidget {
  const ProfileForm({super.key, required this.nameController});
  final TextEditingController nameController;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    // TODO: implement createState
    return _ProfileFormState();
  }
}

class _ProfileFormState extends ConsumerState<ProfileForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  bool _initialized = false;
  void dispose() {
    super.dispose();
    _emailController.dispose();
    widget.nameController.dispose();
    _phoneController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(getProfileProvider);

    currentUser.whenData((data) {
      if (!_initialized && data != null) {
        widget.nameController.text = data.name;
        _emailController.text = data.email;
        _phoneController.text = data.email; // <- corrected
        _initialized = true;
      }
    });
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.05),

          buidTextField(
            context: context,
            label: 'Name',
            data: Icons.person_outlined,
            controller: widget.nameController,
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
          buidTextField(
            context: context,

            label: 'Email',
            data: Icons.email_outlined,
            controller: _emailController,
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
          buidTextField(
            context: context,
            label: 'Phone',
            data: Icons.phone,
            controller: _phoneController,
          ),
          SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
        ],
      ),
    );
  }

  Widget buidTextField({
    required BuildContext context,
    required String label,
    required IconData data,
    String? intialValue,
    required TextEditingController controller,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      initialValue: intialValue,
      controller: controller,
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
