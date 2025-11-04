import 'package:flutter/material.dart';
import 'package:producs_manager/models/product.dart';
import 'package:producs_manager/presentation/screens/product_form.dart';
import 'package:producs_manager/providers/product_provider.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Product> lstProducts = [];
  List<Product> lstFiltered = [];
  bool isTimeOut = false;
  String? brandSelected;
  final List<String> lstBrands = ['TODOS', 'Xiomi', 'HP', 'DELL', 'MSI'];

  Future<void> _loadProducts() async {
    ProductProvider productProvider = ProductProvider();
    var data = await productProvider.getAllProducts();

    if (data.isNotEmpty) {
      setState(() {
        lstProducts = data;
        isTimeOut = false;
      });
    } else {
      await Future.delayed(Duration(seconds: 3));
      setState(() {
        isTimeOut = true;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Productos")),
      body: Column(
        children: [
          Text(
            "LISTADO DE PRODUCTOS",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.all(40),
            child: Column(
              children: [
                DropdownButtonFormField(
                  decoration: InputDecoration(
                    labelText: 'Filtrar por marca',
                    icon: Icon(
                      Icons.filter_list_alt,
                      color: Colors.blueAccent[200],
                    ),
                  ),
                  items: lstBrands.map((brand) {
                    return DropdownMenuItem(value: brand, child: Text(brand));
                  }).toList(),
                  onChanged: (value) {
                    brandSelected = value;
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Debe seleccionar una marca';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    lstFiltered = lstProducts;
                    setState(() {
                      lstProducts = lstProducts
                          .where((product) => product.brand == brandSelected)
                          .toList();
                    });
                  },
                  child: Text("Aplicar Filtro"),
                ),
              ],
            ),
          ),
          SizedBox(height: 40),
          lstProducts.isEmpty
              ? (isTimeOut
                    ? Center(child: Text("No hay productos registrados"))
                    : Center(child: CircularProgressIndicator()))
              : Expanded(
                  child: ListView.builder(
                    itemCount: lstProducts.length,
                    itemBuilder: (context, index) {
                      final tempProduct = lstProducts[index];
                      return ListTile(
                        trailing: GestureDetector(
                          onTap: () async {
                            var response = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ProductForm(product: tempProduct),
                              ),
                            );
                            _loadProducts();
                          },
                          child: Icon(
                            Icons.edit_document,
                            color: Colors.lightBlue,
                          ),
                        ),
                        title: Text(tempProduct.name),
                        subtitle: Text(
                          "Precio: ${tempProduct.price} - Stock ${tempProduct.stock}",
                        ),
                        leading: Icon(
                          Icons.shopify_rounded,
                          color: Colors.green,
                        ),
                        onLongPress: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                icon: Icon(
                                  Icons.warning_amber_rounded,
                                  color: Colors.deepOrange,
                                ),
                                title: Text("Importante:"),
                                content: Text(
                                  "¿Esta seguro de eliminar el registro?",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(false);
                                    },
                                    child: Text("No"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop(true);
                                      ProductProvider productProvider =
                                          ProductProvider();
                                      productProvider.deleteProduct(
                                        tempProduct.id!,
                                      );

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          backgroundColor:
                                              Colors.greenAccent[100],
                                          content: ListTile(
                                            title: Text('Exito:'),
                                            subtitle: Text(
                                              'Producto ${tempProduct.name} eliminado exitosamente',
                                            ),
                                            leading: Icon(
                                              Icons.done,
                                              color: Colors.green[900],
                                            ),
                                          ),
                                        ),
                                      );

                                      _loadProducts();
                                    },
                                    child: Text("Sí"),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: "product_fab",
        child: Icon(Icons.add_box_outlined),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductForm()),
          );
          _loadProducts();
        },
      ),
    );
  }
}
