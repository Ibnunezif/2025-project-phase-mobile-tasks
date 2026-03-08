import 'package:e_commerce/pages/add_update_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/home_page_widgets/product_card.dart';
import '../widgets/home_page_widgets/top_header.dart';
import 'data.dart'; // Ensure this contains your List<Product> productData

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: Container(
          margin: const EdgeInsets.all(5.0),
          decoration: BoxDecoration(
            color: Colors.grey[400],
            borderRadius: BorderRadius.circular(10),
          ),
          width: 50.0,
          height: 50.0,
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "July-14-2023",
              style: GoogleFonts.syne(
                color: Colors.grey[600],
                fontWeight: FontWeight.normal,
                fontSize: 12,
              ),
            ),
            Text.rich(
              TextSpan(
                text: "Hello, ",
                style: GoogleFonts.sora(
                  color: Colors.black54,
                  fontSize: 18,
                  fontWeight: FontWeight.normal,
                ),
                children: [
                  TextSpan(
                    text: "Abdulbasit",
                    style: GoogleFonts.sora(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 15, top: 8, bottom: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey, width: 1),
            ),
            width: 40.0,
            height: 40.0,
            child: Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    size: 22,
                  ),
                ),
                Positioned(
                  top: 13,
                  right: 11,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 15.0),
          const TopHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: productData.length,
              itemBuilder: (context, index) {
                final product = productData[index];
                return ProductCard(
                  name: product.name,
                  price: product.price,
                  category: product.category,
                  image: product.image,
                  description: product.description,
                  sizes: product.sizes,
                  rate: product.rate,
                );
              },
            ),
          )
        ],
      ),
      floatingActionButton: SizedBox(
        height: 70,
        width: 70,
        child: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: const Color(0xFF3F51F3),
          foregroundColor: Colors.white,
          onPressed: () {
            // Navigator returns a Future; .then() runs when user returns
            Navigator.of(context)
                .push(
              MaterialPageRoute(builder: (context) => const AddUpdatePage()),
            )
                .then((value) {
              // Refresh the list when coming back
              setState(() {});
            });
          },
          child: const Icon(
            Icons.add,
            size: 45,
          ),
        ),
      ),
    );
  }
}
