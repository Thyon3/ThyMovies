import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_online_shopping_uil/features/profile/controller/get_profile.dart';
import 'package:responsive_online_shopping_uil/features/profile/widget/profile_form.dart';

class EditProfile extends ConsumerStatefulWidget {
  const EditProfile({super.key});

  @override
  ConsumerState<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends ConsumerState<EditProfile> {
  final TextEditingController _nameController = TextEditingController();
  File? _selectedImage;

  @override
  Widget build(BuildContext context) {
    final currenUser = ref.watch(getProfileProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new, size: 25),
        ),
        title: Text(
          'Edit Your Profile',
          style: GoogleFonts.poppins(
            textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 30, left: 30, right: 20, bottom: 20),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: MediaQuery.sizeOf(context).width * 0.2,
                    backgroundImage:
                        _selectedImage != null
                            ? FileImage(_selectedImage!) as ImageProvider
                            : AssetImage('assets/images/image.png'),
                  ),
                  Positioned(
                    top: MediaQuery.sizeOf(context).height * 0.12,
                    right: MediaQuery.sizeOf(context).width * 0.01,
                    child: CircleAvatar(
                      radius: MediaQuery.sizeOf(context).width * 0.06,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: IconButton(
                        onPressed: () {
                          _showBottomPhotoOption(context);
                        },
                        icon: Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.008),
            ProfileForm(nameController: _nameController),
            ElevatedButton(
              onPressed:
                  ref.watch(getProfileProvider).isLoading
                      ? null
                      : () {
                        ref
                            .watch(getProfileProvider.notifier)
                            .updateProfile(
                              name: _nameController.text,
                              image: _selectedImage!,
                              context: context,
                            );
                      },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.sizeOf(context).width * 0.2,
                  vertical: MediaQuery.sizeOf(context).height * 0.008,
                ),
                elevation: 5,
              ),
              child:
                  ref.watch(getProfileProvider).isLoading
                      ? CircularProgressIndicator()
                      : Text(
                        'Save Changes',
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBottomPhotoOption(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      builder:
          (context) => Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(40)),
            padding: EdgeInsets.symmetric(
              vertical: MediaQuery.sizeOf(context).height * 0.04,
              horizontal: MediaQuery.sizeOf(context).width * 0.06,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Text(
                    'Change Profile Picture',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
                ListTile(
                  leading: Icon(
                    Icons.camera_alt_outlined,
                    size: 30,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: Text(
                    'Take Photo',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right_outlined,
                    size: 30,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.camera);
                  },
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
                ListTile(
                  leading: Icon(
                    Icons.photo_library_outlined,
                    size: 30,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: Text(
                    'Choose from Gallery',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    size: 30,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _pickImage(ImageSource.gallery);
                  },
                ),
              ],
            ),
          ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: source);

    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }
}
