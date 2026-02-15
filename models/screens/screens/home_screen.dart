import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import 'dart:io';

class HomeScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var productProvider = Provider.of<ProductModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("ZT - Zimpeto Trader"),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Nome do produto",
                    hintStyle: TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Colors.grey[900],
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: descController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Descrição",
                    hintStyle: TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: Colors.grey[900],
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () async {
                    final ImagePicker picker = ImagePicker();
                    final XFile? image =
                        await picker.pickImage(source: ImageSource.gallery);

                    productProvider.addProduct(
                      Product(
                        name: nameController.text,
                        description: descController.text,
                        imagePath: image?.path,
                      ),
                    );

                    nameController.clear();
                    descController.clear();
                  },
                  child: Text("Adicionar Produto"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                )
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: productProvider.products.length,
              itemBuilder: (context, index) {
                var p = productProvider.products[index];
                return Card(
                  color: Colors.grey[900],
                  child: ListTile(
                    leading: p.imagePath != null
                        ? Image.file(File(p.imagePath!), width: 50, height: 50, fit: BoxFit.cover)
                        : Icon(Icons.image, color: Colors.white),
                    title: Text(p.name, style: TextStyle(color: Colors.white)),
                    subtitle: Text(p.description, style: TextStyle(color: Colors.grey)),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
