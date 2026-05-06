import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            child: Column(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                  ),
                ),
                SizedBox(height: 10),
                Text("Elliy Williams"),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              
              itemCount: 4,
              itemBuilder: (context, index) {
                return ListTile(leading: Text("hello"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
