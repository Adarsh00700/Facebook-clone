import 'package:facebook/marketplace.dart';
import 'package:flutter/material.dart';

class FriendsScreen extends StatelessWidget {
  const FriendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Friends",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔘 Filter Chips
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  _chip("76 online", true),
                  const SizedBox(width: 8),
                  _chip("Suggestions", false),
                  const SizedBox(width: 8),
                  _chip("Your friends", false),
                ],
              ),
            ),

            const Divider(),

            // 🔹 Friend Request Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Friend requests 5",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text("See all", style: TextStyle(color: Colors.blue)),
                ],
              ),
            ),

            // 🔹 Friend Request List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: friends.length,
              itemBuilder: (context, index) {
                final friend = friends[index];
                return _friendRequestItem(
                  friend["image"]!,
                  friend["name"]!,
                  friend["mutual"]!,
                  context,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // 🔘 Chip Widget
  Widget _chip(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Colors.grey[300] : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          if (active)
            const Padding(
              padding: EdgeInsets.only(right: 6),
              child: CircleAvatar(radius: 4, backgroundColor: Colors.green),
            ),
          Text(text),
        ],
      ),
    );
  }

  // 👤 Friend Request Item
  Widget _friendRequestItem(
    String image,
    String name,
    String mutual,
    BuildContext context,
  ) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 35, backgroundImage: AssetImage(image)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(mutual, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 10), // 🔵 Confirm & Delete Buttons
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MarketplaceScreen(),
                            ),
                          );
                        },
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              Colors.blue,
                            ),

                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Confirm",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        style: ButtonStyle(
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Delete",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final List<Map<String, String>> friends = [
  {
    "image": "assets/images/shafeeq.jpeg",
    "name": "Shafeeq",
    "mutual": "14 mutual friends · 3y",
  },
  {"image": "assets/images/bmw.jpg", "name": "Adarsh", "mutual": "1y"},
  {
    "image": "assets/images/vyshnav.jpeg",
    "name": "Vyshnav",
    "mutual": "5 mutual friends · 1y",
  },
  {
    "image": "assets/images/download (3).jpg",
    "name": "Junaid",
    "mutual": "4 mutual friends · 3y",
  },
  {
    "image": "assets/images/lakshmi.jpg",
    "name": "Lakshmi",
    "mutual": "4 mutual friends · 3y",
  },
  {
    "image": "assets/images/walter.jpg",
    "name": "shafi",
    "mutual": "90 mutual friends · 3y",
  },
];
