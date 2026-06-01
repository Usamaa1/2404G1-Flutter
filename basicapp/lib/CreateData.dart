import 'dart:convert';
import 'dart:typed_data';

import 'package:basicapp/CreateTextField.dart';
import 'package:basicapp/ViewData.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CreateData extends StatefulWidget {
  const CreateData({super.key});

  @override
  State<CreateData> createState() => _CreateDataState();
}

class _CreateDataState extends State<CreateData> {
  @override
  String? imageGlobal;

  Widget build(BuildContext context) {
    TextEditingController prodName = TextEditingController();
    TextEditingController prodPrice = TextEditingController();
    TextEditingController prodDescription = TextEditingController();

    Future<void> pickImage() async {
      try {
        final pickedImage = await ImagePicker().pickImage(
          source: ImageSource.gallery,
        );

        if (pickedImage != null) {
          Uint8List image = await pickedImage.readAsBytes();
          String base64Image = base64Encode(image);

          print(base64Image);

          setState(() {
            imageGlobal = base64Image;
          });
        }
      } catch (e) {
        print(e);
      }
    }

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

          imageGlobal != null
              ? Image.memory(
                  base64Decode(imageGlobal!),
                  height: 200,
                  width: 200,
                )
              : Text("Image not selected"),

          ElevatedButton(onPressed: pickImage, child: Text("Choose Image")),
          SizedBox(height: 10),
          ElevatedButton(onPressed: addProducts, child: Text("Add")),
          SizedBox(height: 10),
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
