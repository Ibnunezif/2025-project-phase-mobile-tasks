import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../pages/product_detail_page.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  final String category;
  final String image;
  final String description;
  final List<int> sizes;
  final String rate;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.category,
    required this.image,
    required this.description,
    required this.sizes,
    required this.rate
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(
              name: name,
              price: price,
              image: image,
              description: description,
              sizes: sizes,
              category: category,
              rate: rate,
            ),
          ),
        );
      },
      child: Card(
        color: Colors.white,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(image, fit: BoxFit.cover),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 20,
                      color: const Color(0xFF3E3E3E),
                    ),
                  ),
                  Text(
                    price,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: const Color(0xFF3E3E3E),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    category,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: const Color(0xFFAAAAAA),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, size: 20, color: Color(0xFFFFD700)),
                      const SizedBox(width: 2),
                      Text(rate),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}