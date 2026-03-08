import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextAreaWidget extends StatelessWidget {
  final String text;
  final bool isDouble;
  final int line;
  final TextEditingController controller;

  const TextAreaWidget({
    super.key,
    required this.text,
    this.isDouble = false,
    this.line = 1,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // aligns label to the left
      children: [
        Text(
          text,
          textAlign: TextAlign.left,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF3E3E3E),
          ),
        ),
        const SizedBox(height: 5),
        TextFormField(
          controller: controller,
          textAlign: TextAlign.left,
          keyboardType: isDouble ? TextInputType.number : TextInputType.text,
          maxLines: line,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF3F3F3),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
          style: const TextStyle(
            color: Color(0xFF3E3E3E),
          ),
        ),
      ],
    );
  }
}