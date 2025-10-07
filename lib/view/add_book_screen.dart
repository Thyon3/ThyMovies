import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_online_shopping_uil/features/books/controllers/add_book.dart';
import 'package:responsive_online_shopping_uil/widget/add_book_label.dart';
import 'package:responsive_online_shopping_uil/widget/custom_long_text_text_field.dart';
import 'package:responsive_online_shopping_uil/widget/custom_textfield.dart';
import 'package:responsive_online_shopping_uil/widget/elevated_button.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:responsive_online_shopping_uil/widget/rating_input.dart';

class AddBookScreen extends ConsumerStatefulWidget {
  const AddBookScreen({super.key});

  @override
  ConsumerState<AddBookScreen> createState() {
    // TODO: implement createState
    return _AddBookScreenState();
  }
}

class _AddBookScreenState extends ConsumerState<AddBookScreen> {
  final TextEditingController _bookTitleController = TextEditingController();
  final TextEditingController _storyLineController = TextEditingController();
  File? _selectedImage;
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _bookTitleController.dispose();
    _storyLineController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rating = ref.watch(ratingValueProvider);
    final double screenHeight = MediaQuery.sizeOf(context).height;
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final isDark = Theme.of(context).colorScheme.brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            top: screenHeight * 0.09,
            left: screenWidth * 0.05,
            right: screenWidth * 0.05,
            bottom: screenHeight * 0.09,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    'Post Your book Recomendation',
                    style: GoogleFonts.lato(
                      textStyle: TextStyle(
                        fontSize: screenWidth * 0.06,
                        fontWeight: FontWeight.w800,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    'share your favourite books with others',
                    style: GoogleFonts.lato(
                      textStyle: TextStyle(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withAlpha(100),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.03),
              AddBookLabel(label: 'Book Title'),
              SizedBox(height: screenHeight * 0.01),
              CustomTextfield(
                label: 'Enter book title',
                isPassowrd: false,
                prefixIcon: Iconsax.book,
                controller: _bookTitleController,
              ),

              SizedBox(height: screenHeight * 0.02),

              AddBookLabel(label: 'your Rating'),
              SizedBox(height: screenHeight * 0.01),

              RatingInput(),
              SizedBox(height: screenHeight * 0.02),

              AddBookLabel(label: 'Book Image'),
              SizedBox(height: screenHeight * 0.01),
              _selectedImage != null
                  ? GestureDetector(
                    onTap: _pickImage,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        _selectedImage!,
                        width: double.infinity,
                        // height: double.infinity,r
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                  : Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color:
                            isDark
                                ? Colors.white.withAlpha(100)
                                : Colors.black.withAlpha(100),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: screenHeight * 0.25,
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            _pickImage();
                          },
                          icon: Icon(
                            Icons.image,
                            size: screenWidth * 0.1,
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withAlpha(100),
                          ),
                        ),

                        Text(
                          // textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          'Tap to select image',
                          style: GoogleFonts.lato(
                            textStyle: TextStyle(
                              fontSize: screenWidth * 0.05,
                              fontWeight: FontWeight.w500,
                              color:
                                  isDark
                                      ? Colors.white.withAlpha(120)
                                      : Colors.black.withAlpha(170),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

              SizedBox(height: screenHeight * 0.02),
              AddBookLabel(label: 'Story Line'),

              SizedBox(height: screenHeight * 0.01),
              CustomLongTextTextField(
                controller: _storyLineController,
                label: 'write your reviews or thoughts about this book...',
              ),
              SizedBox(height: screenHeight * 0.03),
              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.053),
                child: CustomElevatedButton(
                  isloading: ref.watch(addBookProvider).isLoading,
                  label: 'Post',
                  onpressed: () {
                    if (_selectedImage != null) {
                      ref
                          .read(addBookProvider.notifier)
                          .postBook(
                            context: context,
                            storyLine: _storyLineController.text.trim(),
                            title: _bookTitleController.text.trim(),
                            category: 'General', // replace as needed
                            rating: rating,
                            image: _selectedImage!,
                          );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please select an image')),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    final ImagePicker _picker = ImagePicker();

    if (!mounted) return;

    // Show dialog to choose image source
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Image Source'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () async {
                  Navigator.pop(context); // Close dialog
                  final XFile? image = await _picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (image != null && mounted) {
                    setState(() {
                      _selectedImage = File(image.path);
                    });
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () async {
                  Navigator.pop(context); // Close dialog
                  final XFile? image = await _picker.pickImage(
                    source: ImageSource.camera,
                  );
                  if (image != null && mounted) {
                    setState(() {
                      _selectedImage = File(image.path);
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
