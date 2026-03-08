import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/add_update_page_widget/image_picker_region.dart';
import '../widgets/add_update_page_widget/text_area_widget.dart';
import 'data.dart';

class AddUpdatePage extends StatefulWidget {
  const AddUpdatePage({super.key});

  @override
  State<AddUpdatePage> createState() => _AddUpdatePageState();
}

class _AddUpdatePageState extends State<AddUpdatePage> {
  final nameController = TextEditingController();
  final categoryController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.white,
          useDefaultSemanticsOrder: false,
          leading: IconButton(
              onPressed: (){
                Navigator.of(context).pop();
              },
               icon: IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Padding(
              padding: EdgeInsets.only(left: 6),
              child: Icon(
                Icons.arrow_back_ios,
                size: 20,
                color: Color(0xFF3F51F3),
              ),
            ),
          ),
          ),
          title: Text(
              "Add Product",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
                fontSize: 18,
                color: Color(0xFF3E3E3E),
              ),
          ),
        ),
        body: Padding(
          padding: EdgeInsetsGeometry.fromLTRB(20, 0, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImagePickerRegion(),
              TextAreaWidget(
                text:"name",controller:nameController),
              TextAreaWidget(
                text:"category",controller:categoryController),
              TextAreaWidget(
                text:"price", isDouble: true,controller:priceController),
              TextAreaWidget(
                text:"description", line: 4,controller:descriptionController),
              Column(
                children: [
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 50,// make button full width
                    child: ElevatedButton(
                      onPressed: () {
                        final newProduct = Product(
                          name: nameController.text,
                          category: categoryController.text,
                          price: "\$${priceController.text}", // Format price with $
                          description: descriptionController.text,
                          image: "images/img.png", // Placeholder or use image from ImagePickerRegion
                          rate: "(0.0)", // Initial rating
                          sizes: [42, 43, 44, 45], // Default sizes
                        );

                        productData.add(newProduct);

                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        backgroundColor: const Color(0xFF3F51F3),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      child: Text(
                        "ADD",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        side: const BorderSide(
                          color: Color(0xFFFF1313),
                          width: 1,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      child: Text(
                        "DELETE",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFFF1313),
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          )
        )
      ),
    );
  }
}
