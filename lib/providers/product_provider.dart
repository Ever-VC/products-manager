import 'dart:async';

import 'package:producs_manager/database/db_conn.dart';
import 'package:producs_manager/models/product.dart';

class ProductProvider {
  SqliteConnection connection = SqliteConnection();

  Future<void> insertProduct(Product product) async {
    final db = await connection.database;
    var response = await db.insert('product', product.toMap());
    print('Se ha insertado? $response');
  }

  Future<void> deleteProduct(int id) async {
    final db = await connection.database;
    var response = await db.delete('product', where: 'id=?', whereArgs: [id]);
    print("ELIMINANDO: $response");
  }

  Future<List<Product>> getAllProducts() async {
    final db = await connection.database;
    final List<Map<String, dynamic>> maps = await db.query('product');
    return maps.map((map) => Product.fromMap(map)).toList();
  }
}
