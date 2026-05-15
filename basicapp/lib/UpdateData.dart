import 'package:basicapp/CreateTextField.dart';
import 'package:basicapp/ViewData.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UpdateData extends StatelessWidget {
  const UpdateData({
    super.key,
    required this.id,
    this.prodName,
    this.prodPrice,
    this.prodDesc,
  });

  final String id;
  final String? prodName;
  final String? prodPrice;
  final String? prodDesc;

  @override
  Widget build(BuildContext context) {
    TextEditingController prodName = TextEditingController();
    TextEditingController prodPrice = TextEditingController();
    TextEditingController prodDescription = TextEditingController();

    prodName.text = this.prodName ?? '';
    prodPrice.text = this.prodPrice ?? '';
    prodDescription.text = prodDesc ?? '';

    // addProducts() async {
    //   CollectionReference products = FirebaseFirestore.instance.collection(
    //     "products",
    //   );
    //   try {
    //     await products.add({
    //       "prodName": prodName.text,
    //       "prodPrice": prodPrice.text,
    //       "prodDescription": prodDescription.text,
    //     });
    //     print("Product Added Successfully!");
    //   } catch (e) {
    //     print(e);
    //   }
    // }

    Future<void> updateUser() {
      CollectionReference products = FirebaseFirestore.instance.collection(
        "products",
      );
      return products
          .doc(id)
          .update({
            "prodName": prodName.text,
            "prodPrice": prodPrice.text,
            "prodDescription": prodDescription.text,
          })
          .then(
            (value) => {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ViewData()),
              ),
            },
          )
          .catchError((error) => print("Failed to update product: $error"));
    }

    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Update Data"))),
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
          ElevatedButton(onPressed: updateUser, child: Text("Update")),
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
