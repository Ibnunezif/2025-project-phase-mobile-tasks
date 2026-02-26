import 'dart:io';

/// ================= PRODUCT CLASS =================
/// Demonstrates Encapsulation
class Product {
  String _name;
  String _description;
  double _price;

  Product(this._name, this._description, this._price);

  // Getters
  String get name => _name;
  String get description => _description;
  double get price => _price;

  // Setters with validation
  set name(String value) {
    if (value.isNotEmpty) {
      _name = value;
    }
  }

  set description(String value) {
    if (value.isNotEmpty) {
      _description = value;
    }
  }

  set price(double value) {
    if (value >= 0) {
      _price = value;
    }
  }

  @override
  String toString() {
    return "Name: $_name | Description: $_description | Price: \$$_price";
  }
}

/// ================= PRODUCT MANAGER CLASS =================
/// Demonstrates Abstraction
class ProductManager {
  final List<Product> _products = [];

  // Add product
  void addProduct(Product product) {
    _products.add(product);
    print("Product added successfully.");
  }

  // View all products
  void viewAllProducts() {
    if (_products.isEmpty) {
      print("No products available.");
      return;
    }

    for (int i = 0; i < _products.length; i++) {
      print("[$i] ${_products[i]}");
    }
  }

  // View single product
  void viewProduct(int index) {
    if (index < 0 || index >= _products.length) {
      print("Product not found.");
      return;
    }
    print(_products[index]);
  }

  // Edit product
  void editProduct(int index, String name, String desc, double price) {
    if (index < 0 || index >= _products.length) {
      print("Product not found.");
      return;
    }

    _products[index].name = name;
    _products[index].description = desc;
    _products[index].price = price;

    print("Product updated successfully.");
  }

  // Delete product
  void deleteProduct(int index) {
    if (index < 0 || index >= _products.length) {
      print("Product not found.");
      return;
    }

    _products.removeAt(index);
    print("Product deleted successfully.");
  }
}

/// ================= MAIN (CLI) =================
void main() {
  ProductManager manager = ProductManager();
  bool running = true;

  while (running) {
    print("\n===== eCommerce Menu =====");
    print("1. Add Product");
    print("2. View All Products");
    print("3. View Single Product");
    print("4. Edit Product");
    print("5. Delete Product");
    print("6. Exit");

    stdout.write("Choose an option: ");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write("Enter name: ");
        String name = stdin.readLineSync() ?? "";

        stdout.write("Enter description: ");
        String desc = stdin.readLineSync() ?? "";

        stdout.write("Enter price: ");
        double price = double.tryParse(stdin.readLineSync() ?? "") ?? -1;

        if (price < 0) {
          print("Invalid price.");
          break;
        }

        manager.addProduct(Product(name, desc, price));
        break;

      case '2':
        manager.viewAllProducts();
        break;

      case '3':
        stdout.write("Enter product index: ");
        int index = int.tryParse(stdin.readLineSync() ?? "") ?? -1;
        manager.viewProduct(index);
        break;

      case '4':
        stdout.write("Enter product index: ");
        int index = int.tryParse(stdin.readLineSync() ?? "") ?? -1;

        stdout.write("Enter new name: ");
        String name = stdin.readLineSync() ?? "";

        stdout.write("Enter new description: ");
        String desc = stdin.readLineSync() ?? "";

        stdout.write("Enter new price: ");
        double price = double.tryParse(stdin.readLineSync() ?? "") ?? -1;

        if (price < 0) {
          print("Invalid price.");
          break;
        }

        manager.editProduct(index, name, desc, price);
        break;

      case '5':
        stdout.write("Enter product index: ");
        int index = int.tryParse(stdin.readLineSync() ?? "") ?? -1;
        manager.deleteProduct(index);
        break;

      case '6':
        running = false;
        print("Exiting application...");
        break;

      default:
        print("Invalid option. Try again.");
    }
  }
}