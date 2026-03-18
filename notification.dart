import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search, color: Colors.black),
          ),
        ],
      ),
      body: ListView(
        children: const [
          // 🔵 NEW SECTION
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "New",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),

          NotificationTile(
            isNew: true,
            name: "Vyshnav",
            message: "reacted to your photo.",
            time: "3h",
            image: "assets/images/vyshnav.jpeg",
            icon: Icons.thumb_up,
            iconColor: Colors.blue,
          ),

          NotificationTile(
            isNew: true,
            name: "Junaid",
            message: "commented on your photo.",
            time: "8h",
            image: "assets/images/download (3).jpg",
            icon: Icons.comment,
            iconColor: Colors.green,
          ),

          NotificationTile(
            isNew: true,
            name: "Nihad",
            message: "commented on your photo.",
            time: "8h",
            image: "assets/images/download (2).jpg",
            icon: Icons.comment,
            iconColor: Colors.green,
          ),

          NotificationTile(
            isNew: true,
            name: "Shafeeq",
            message: "reacted to your photo.",
            time: "3h",
            image: "assets/images/shafeeq.jpeg",
            icon: Icons.thumb_up,
            iconColor: Colors.blue,
          ),

          NotificationTile(
            isNew: true,
            name: "yadhu krishnan",
            message: "reacted to your photo.",
            time: "3h",
            image: "assets/images/download (1).jpg",
            icon: Icons.thumb_up,
            iconColor: Colors.blue,
          ),

          NotificationTile(
            isNew: true,
            name: "shaffyyyy",
            message: "reacted to your photo.",
            time: "3h",
            image: "assets/images/walter.jpg",
            icon: Icons.thumb_up,
            iconColor: Colors.blue,
          ),

          // 🔵 EARLIER
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Earlier",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),

          NotificationTile(
            isNew: false,
            name: "Rinshad",
            message: "liked your photo.",
            time: "18h",
            image: "assets/images/X.jpg",
            icon: Icons.thumb_up,
            iconColor: Colors.blue,
          ),
        ],
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final bool isNew;
  final String name;
  final String message;
  final String time;
  final String image;
  final IconData icon;
  final Color iconColor;

  const NotificationTile({
    super.key,
    required this.isNew,
    required this.name,
    required this.message,
    required this.time,
    required this.image,
    required this.icon,
    required this.iconColor,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      color: isNew ? Colors.blue[50] : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 👤 Profile + Reaction Icon
          Stack(
            children: [
              CircleAvatar(radius: 28, backgroundImage: AssetImage(image)),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: iconColor,
                  child: Icon(icon, size: 12, color: Colors.white),
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),

          // 📝 Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: " $message"),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
