class Product {
  final String name;
  final String price;
  final String image;
  final String description;
  final String category;
  final List<int> sizes;
  final String rate;

  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    required this.category,
    required this.sizes,
    required this.rate,
  });
}

List<Product> productData = [
  Product(
    name: "Derby Leather",
    price: "\$1206",
    category: "Men's Shoe",
    image: "images/img.png",
    description: "A derby leather shoe is a classic and versatile footwear option characterized by its open lacing system, where the shoelace eyelets are sewn on top of the vamp (the upper part of the shoe). This design feature provides a more relaxed and casual look compared to the closed lacing system of oxford shoes. Derby shoes are typically made of high-quality leather, known for its durability and elegance, making them suitable for both formal and casual occasions. With their timeless style and comfortable fit, derby leather shoes are a staple in any well-rounded wardrobe.",
    sizes: [42, 43, 44, 45, 46, 47, 48],
    rate: "(4.0)",
  ),
  Product(
    name: "Derby Shoes",
    price: "\$1200",
    category: "Men's Shoe",
    image: "images/img.png",
    description: "A derby leather shoe is a classic and versatile footwear option characterized by its open lacing system, where the shoelace eyelets are sewn on top of the vamp (the upper part of the shoe). This design feature provides a more relaxed and casual look compared to the closed lacing system of oxford shoes. Derby shoes are typically made of high-quality leather, known for its durability and elegance, making them suitable for both formal and casual occasions. With their timeless style and comfortable fit, derby leather shoes are a staple in any well-rounded wardrobe.",
    sizes: [42, 43, 44, 45, 46, 47, 48],
    rate: "(4.5)",
  ),
  Product(
    name: "Leather Shoes",
    price: "\$125",
    category: "Men's Shoe",
    image: "images/img.png",
    description: "A derby leather shoe is a classic and versatile footwear option characterized by its open lacing system, where the shoelace eyelets are sewn on top of the vamp (the upper part of the shoe). This design feature provides a more relaxed and casual look compared to the closed lacing system of oxford shoes. Derby shoes are typically made of high-quality leather, known for its durability and elegance, making them suitable for both formal and casual occasions. With their timeless style and comfortable fit, derby leather shoes are a staple in any well-rounded wardrobe.",
    sizes: [42, 43, 44, 45, 46, 47, 48],
    rate: "(4.1)",
  ),
  Product(
    name: "Shoes",
    price: "\$120",
    category: "Men's Shoe",
    image: "images/img.png",
    description: "A derby leather shoe is a classic and versatile footwear option characterized by its open lacing system, where the shoelace eyelets are sewn on top of the vamp (the upper part of the shoe). This design feature provides a more relaxed and casual look compared to the closed lacing system of oxford shoes. Derby shoes are typically made of high-quality leather, known for its durability and elegance, making them suitable for both formal and casual occasions. With their timeless style and comfortable fit, derby leather shoes are a staple in any well-rounded wardrobe.",
    sizes: [42, 43, 44, 45, 46, 47, 48],
    rate: "(4.4)",
  ),
  Product(
    name: "Derby",
    price: "\$120",
    category: "Men's Shoe",
    image: "images/img.png",
    description: "A derby leather shoe is a classic and versatile footwear option characterized by its open lacing system, where the shoelace eyelets are sewn on top of the vamp (the upper part of the shoe). This design feature provides a more relaxed and casual look compared to the closed lacing system of oxford shoes. Derby shoes are typically made of high-quality leather, known for its durability and elegance, making them suitable for both formal and casual occasions. With their timeless style and comfortable fit, derby leather shoes are a staple in any well-rounded wardrobe.",
    sizes: [42, 43, 44, 45, 46, 47, 48],
    rate: "(3.0)",
  ),
];
