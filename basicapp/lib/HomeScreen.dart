import 'package:basicapp/MyDrawer.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {


    List<Image> images = [
      Image.network(
        "https://images.unsplash.com/photo-1505533321630-975218a5f66f?q=80&w=1374&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
      Image.network(
        "https://images.unsplash.com/photo-1591779051696-1c3fa1469a79?q=80&w=1374&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
      Image.network(
        "https://plus.unsplash.com/premium_photo-1669357657874-34944fa0be68?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
      Image.network(
        "https://images.unsplash.com/photo-1530076886461-ce58ea8abe24?q=80&w=1471&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      ),
    ];




    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      drawer: MyDrawer(),

      // drawer: Drawer(
      //   child: Column(
      //     children: [
      //       DrawerHeader(
      //         child: Column(
      //           mainAxisAlignment: MainAxisAlignment.center,
      //           children: [
      //             CircleAvatar(
      //               radius: 30,
      //               backgroundImage: NetworkImage(
      //                 "https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      //               ),
      //             ),
      //             SizedBox(height: 10),
      //             Text(
      //               "Elliy Williams",
      //               style: TextStyle(
      //                 fontSize: 20,

      //                 // color: Colors.pinkAccent,
      //                 // letterSpacing: 10,
      //                 // wordSpacing: 30,
      //                 // fontStyle: FontStyle.italic,
      //                 // fontWeight: FontWeight(1000),
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),

      //       ListTile(leading: Icon(Icons.home), title: Text("Home")),
      //       ListTile(
      //         onTap: () {
      //           Navigator.push(
      //             context,
      //             MaterialPageRoute(builder: (_) => Settings()),
      //           );
      //         },
      //         leading: Icon(Icons.settings),
      //         title: Text("Settings"),
      //       ),
      //       ListTile(
      //         onTap: () {
      //           Navigator.push(
      //             context,
      //             MaterialPageRoute(builder: (_) => ProfileScreen()),
      //           );
      //         },
      //         leading: Icon(Icons.person),
      //         title: Text("Profile"),
      //       ),
      //     ],
      //   ),
      // ),
      // body: Center(child: Text("Home Page")),
      body: Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 400.0,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 2),
              viewportFraction: 1
              ),
            items: images
            
          ),
        ],
      ),
    );
  }
}
