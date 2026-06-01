import 'package:flutter/material.dart';

class OnBoardingScreen extends StatelessWidget {
  OnBoardingScreen({super.key});

  int changePageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> pages = [
      {
        "icons": Icons.shop_sharp,
        'title': 'Hmmm, Healthy food',
        'description':
            "A variety of foods made by the best chef. Ingredients are easy to find, all delicious flavors can only be found at cookbunda",
      },
      {
        "icons": Icons.kayaking,
        'title': 'Fresh Drinks, Stay Fresh',
        'description':
            'Not all food, we provide clear healthy drink options for you. Fresh taste always accompanies you',
      },
      {
        "icons": Icons.hail,
        'title': 'Let\'s Cooking',
        'description':
            'Are you ready to make a dish for your friends or family? create an account and cooks',
      },
    ];

    return Scaffold(
      body: PageView.builder(
        // physics: BouncingScrollPhysics(),
        onPageChanged: (value) {
          changePageIndex = value;
        },
        // reverse: true,
        scrollDirection: Axis.vertical,
        itemCount: pages.length,
        itemBuilder: (context, i) {
          return SizedBox(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(pages[i]["icons"], size: 200),
                SizedBox(height: 20),
                // Image.asset(""),

                Text(
                  pages[i]["title"],
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 20),
                Text(pages[i]["description"]),
                SizedBox(height: 100),
                Center(child: Dot(changePageIndex: i,)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class Dot extends StatelessWidget {
  const Dot({super.key, required this.changePageIndex});

  final int changePageIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          backgroundColor: changePageIndex == 0
              ? Colors.purpleAccent
              : const Color.fromARGB(255, 247, 209, 253),
          radius: 5,
        ),
        CircleAvatar(
          backgroundColor: changePageIndex == 1
              ? Colors.purpleAccent
              : const Color.fromARGB(255, 247, 209, 253),
          radius: 5,
        ),
        CircleAvatar(
          backgroundColor: changePageIndex == 2
              ? Colors.purpleAccent
              : const Color.fromARGB(255, 247, 209, 253),
          radius: 5,
        ),
      ],
    );
  }
}
