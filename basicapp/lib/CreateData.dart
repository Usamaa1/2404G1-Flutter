import 'package:basicapp/CreateTextField.dart';
import 'package:basicapp/ViewData.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CreateData extends StatelessWidget {
  const CreateData({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController prodName = TextEditingController();
    TextEditingController prodPrice = TextEditingController();
    TextEditingController prodDescription = TextEditingController();

    addProducts() async {
      CollectionReference products = FirebaseFirestore.instance.collection(
        "products",
      );
      try {
        await products.add({
          "prodName": prodName.text,
          "prodPrice": prodPrice.text,
          "prodDescription": prodDescription.text,
        });
        print("Product Added Successfully!");
      } catch (e) {
        print(e);
      }
    }

    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Create Data"))),
      body: Column(
        children: [
          CreateTextField(inputController: prodName, labelText: "Product Name"),
          CreateTextField(
            inputController: prodPrice,
            labelText: "Product Price",
          ),
          CreateTextField(
            inputController: prodDescription,
            labelText: "Product Description",
          ),
          ElevatedButton(onPressed: addProducts, child: Text("Add")),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ViewData()),
              );
            },
            child: Text("View Products"),
          ),
        ],
      ),
    );
  }
}
