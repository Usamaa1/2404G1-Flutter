import 'package:flutter/material.dart';

class Whatsappscreen extends StatelessWidget {
  Whatsappscreen({super.key});

  List<Map<String, String>> chatList = [
    {
      "name": "Imran Khan",
      "textMessage": "How are you?",
      "image":
          "https://perseus-strategies.com/wp-content/uploads/Imran_Khan_Chairman_of_the_PTI_in_2023_img.jpg",
      "count": "2",
      "time": "09:00 PM",
    },
    {
      "name": "Alice Johnson",
      "textMessage": "Did you see the new update?",
      "image": "https://randomuser.me/api/portraits/women/1.jpg",
      "count": "1",
      "time": "08:45 PM",
    },
    {
      "name": "Tech Support",
      "textMessage": "Your ticket #402 has been resolved.",
      "image": "https://randomuser.me/api/portraits/lego/1.jpg",
      "count": "0",
      "time": "07:30 PM",
    },
    {
      "name": "Mom",
      "textMessage": "Don't forget to buy milk on your way home!",
      "image": "https://randomuser.me/api/portraits/women/44.jpg",
      "count": "5",
      "time": "06:15 PM",
    },
    {
      "name": "Project Group",
      "textMessage": "James: I've uploaded the final draft.",
      "image": "https://randomuser.me/api/portraits/med/men/5.jpg",
      "count": "12",
      "time": "05:50 PM",
    },
    {
      "name": "David Miller",
      "textMessage": "Let's catch up this weekend.",
      "image": "https://randomuser.me/api/portraits/men/32.jpg",
      "count": "0",
      "time": "04:20 PM",
    },
    {
      "name": "Sarah Connor",
      "textMessage": "Are we still meeting at the cafe?",
      "image": "https://randomuser.me/api/portraits/women/68.jpg",
      "count": "1",
      "time": "03:10 PM",
    },
    {
      "name": "Mark Spencer",
      "textMessage": "Sent you the files via email.",
      "image": "https://randomuser.me/api/portraits/men/46.jpg",
      "count": "0",
      "time": "01:05 PM",
    },
    {
      "name": "Fitness Club",
      "textMessage": "New Yoga session starts at 6 AM tomorrow.",
      "image": "https://randomuser.me/api/portraits/women/12.jpg",
      "count": "3",
      "time": "11:45 AM",
    },
    {
      "name": "Robert Fox",
      "textMessage": "That sounds like a plan! 👍",
      "image": "https://randomuser.me/api/portraits/men/22.jpg",
      "count": "0",
      "time": "Yesterday",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [Icon(Icons.camera_enhance_outlined), Icon(Icons.more_vert)],
        title: Text(
          "WhatsApp",
          style: TextStyle(
            fontWeight: FontWeight(700),
            color: Color.fromARGB(255, 0, 216, 112),
          ),
        ),
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color.fromARGB(255, 230, 230, 230),
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(50),
              ),
              // icon: Icon(Icons.search),
              labelText: "Ask Meta AI or Search...",
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: chatList.length,
              itemBuilder: (context, index) {
                return ListTile(
                  trailing: Column(
                    children: [
                      Text("${chatList[index]["time"]}"),                                           
                      // Text("2/3/26")
                    chatList[index]["count"].toString() == "0" ? SizedBox() :  
                    CircleAvatar(
                        backgroundColor: const Color.fromARGB(255, 0, 216, 112),
                        radius: 10,
                        child:   Text(
                          chatList[index]["count"].toString(),
                          style: TextStyle(fontSize: 12, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                      "${chatList[index]["image"]}",
                    ),
                    // child: Text("A")
                  ),
                  title: Text(
                    "${chatList[index]["name"]}",
                    style: TextStyle(fontWeight: FontWeight(700)),
                  ),
                  subtitle: Text("${chatList[index]["textMessage"]}"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
