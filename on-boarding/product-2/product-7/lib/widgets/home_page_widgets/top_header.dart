import 'package:e_commerce/pages/search_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TopHeader extends StatelessWidget {
  const TopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween, // Pushes search to the right
            children: [
              Text(
                "Available Products",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 24,
                  color: const Color(0xFF3E3E3E),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300, width: 1.5),
                ),
                width: 40.0,
                height: 40.0,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {Navigator.of(context).push(MaterialPageRoute(builder:(context) => SearchPage()));},
                  icon: const Icon(Icons.search_outlined, color: Colors.grey),
                ),
              ),
            ],
          ),
    );
  }
}
