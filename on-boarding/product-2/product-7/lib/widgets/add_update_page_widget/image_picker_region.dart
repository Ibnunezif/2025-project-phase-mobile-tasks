import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerRegion extends StatefulWidget {
  const ImagePickerRegion({super.key});

  @override
  State<ImagePickerRegion> createState() => _ImagePickerRegionState();
}

class _ImagePickerRegionState extends State<ImagePickerRegion> {

  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: 400,
        height: 200,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F3F3),
          borderRadius: BorderRadius.circular(15),
          image: _imageFile != null
              ? DecorationImage(
            image: FileImage(_imageFile!),
            fit: BoxFit.cover,
          )
              : null,
        ),
        child: _imageFile == null
            ? Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.image_outlined,
                size: 50,
              ),
              const SizedBox(height: 8),
              Text(
                "Upload Image",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: const Color(0xFF3E3E3E),
                ),
              ),
            ],
          ),
        )
            : null,
      ),
    );
  }
}