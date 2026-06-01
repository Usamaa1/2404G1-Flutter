import 'package:basicapp/UpdateData.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ViewData extends StatelessWidget {
  const ViewData({super.key});

  @override
  Widget build(BuildContext context) {
    var productsStream = FirebaseFirestore.instance.collection("products");

    return Scaffold(
      appBar: AppBar(title: Center(child: Text("View Products"))),
      body: StreamBuilder(
        stream: productsStream.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Text("Something went wrong!");
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: snapshot.data!.size,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(snapshot.data!.docs[index]["prodName"]),
                subtitle: Text(
                  "${snapshot.data!.docs[index]["prodPrice"]} | ${snapshot.data!.docs[index]["prodDescription"]}",
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () async {
                        await productsStream
                            .doc(snapshot.data!.docs[index].id)
                            .delete()
                            .then((value) => print("User Deleted"))
                            .catchError(
                              (error) =>
                                  print("Failed to delete product: $error"),
                            );
                      },
                      icon: Icon(Icons.delete),
                    ),
                    IconButton(
                      onPressed: () async {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => UpdateData(
                            id:snapshot.data!.docs[index].id,
                            prodName: snapshot.data!.docs[index]["prodName"],
                            prodPrice: snapshot.data!.docs[index]["prodPrice"],
                            prodDesc: snapshot.data!.docs[index]["prodDescription"],
                          )),
                        );
                      },
                      icon: Icon(Icons.edit),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
