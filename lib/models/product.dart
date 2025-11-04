//import 'package:producs_manager/models/brand.dart';

class Product {
  final int? id;
  final String name;
  final double price;
  final int stock;
  final String brand;
  /* final int brand_id;
  final Brand? brand;

  Product(
    this.id,
    this.name,
    this.price,
    this.stock,
    this.brand_id,
    this.brand,
  ); */

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.brand,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'brand': brand,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String,
      price: map['price'] as double,
      stock: map['stock'] as int,
      brand: map['brand'] as String,
    );
  }
}
