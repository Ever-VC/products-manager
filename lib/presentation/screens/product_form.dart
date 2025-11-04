import 'package:flutter/material.dart';
import 'package:producs_manager/models/product.dart';
import 'package:producs_manager/providers/product_provider.dart';

class ProductForm extends StatefulWidget {
  final Product? product;
  const ProductForm({super.key, this.product});

  @override
  // ignore: no_logic_in_create_state
  State<ProductForm> createState() => _ProductFormState(product);
}

class _ProductFormState extends State<ProductForm> {
  final TextEditingController txtName = TextEditingController();
  final TextEditingController txtPrice = TextEditingController();
  final TextEditingController txtStok = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final Product? productToEdit;
  String meesage = "Nuevo Producto";
  final List<String> lstBrands = ['Xiomi', 'HP', 'DELL', 'MSI'];
  String? brandSelected;

  _ProductFormState(this.productToEdit);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meesage)),
      body: Column(
        children: [
          SizedBox(height: 10),
          Text(
            "FORMULARIO DE REGISTRO:",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: EdgeInsets.all(50),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: txtName,
                    decoration: InputDecoration(
                      labelText: 'Nombre del producto',
                      icon: Icon(Icons.shopify_sharp, color: Colors.deepOrange),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'El campo no puede ser vacío.';
                      }
                      //if (int.tryParse(value) == null) {}\
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: txtPrice,
                    decoration: InputDecoration(
                      labelText: 'Precio del producto',
                      icon: Icon(
                        Icons.price_change_outlined,
                        color: Colors.green,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'El campo no puede ser vacío.';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Debe ser un valor entero o decimal, ejemplo: 2.30';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: txtStok,
                    decoration: InputDecoration(
                      labelText: 'Sotck del producto',
                      icon: Icon(
                        Icons.content_paste_outlined,
                        color: Colors.pink,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'El campo no puede ser vacío.';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Debe ser un valor entero, ejemplo: 20';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  DropdownButtonFormField(
                    decoration: InputDecoration(
                      labelText: 'Marca del producto',
                      icon: Icon(Icons.shop_2, color: Colors.cyan),
                      hint: Text("Seleccione la marca."),
                    ),
                    items: lstBrands.map((brand) {
                      return DropdownMenuItem(value: brand, child: Text(brand));
                    }).toList(),
                    onChanged: (value) {
                      brandSelected = value;
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Debe seleccionar una marca.';
                        /* ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.redAccent[100],
                            content: ListTile(
                              title: Text('Error:'),
                              subtitle: Text('Debe seleccionar una categoria'),
                              leading: Icon(
                                Icons.error,
                                color: Colors.red[900],
                              ),
                            ),
                          ),
                        );
                        return; */
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 50),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ProductProvider productProvider = ProductProvider();
                        String name = txtName.text;
                        double price = double.parse(txtPrice.text);
                        int stock = int.parse(txtStok.text);

                        productProvider.insertProduct(
                          Product(
                            name: name,
                            price: price,
                            stock: stock,
                            brand: brandSelected!,
                          ),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.greenAccent[100],
                            content: ListTile(
                              title: Text('Exito:'),
                              subtitle: Text('Producto insertado exitosamente'),
                              leading: Icon(
                                Icons.done,
                                color: Colors.green[900],
                              ),
                            ),
                          ),
                        );
                      }
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.save_as, color: Colors.green),
                        SizedBox(width: 10),
                        Text("Guardar"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
