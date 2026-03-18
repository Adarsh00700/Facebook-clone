import 'package:facebook/marketplace.dart';
import 'package:facebook/notification.dart';
import 'package:facebook/group.dart';
import 'package:facebook/profile.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        backgroundColor: Colors.grey[300],

        // 🔵 TOP APP BAR
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            "facebook",
            style: TextStyle(
              color: Color(0xFF1877F2),
              fontWeight: FontWeight.bold,
              fontSize: 28,
            ),
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.add_box_outlined)),
            IconButton(onPressed: () {}, icon: Icon(Icons.search)),
            IconButton(onPressed: () {}, icon: Icon(Icons.chat)),
          ],
          bottom: const TabBar(
            indicatorColor: Color(0xFF1877F2),
            labelColor: Color(0xFF1877F2),
            unselectedLabelColor: Colors.black54,
            tabs: [
              Tab(icon: Icon(Icons.home)),
              Tab(icon: Icon(Icons.ondemand_video)),
              Tab(icon: Icon(Icons.group)),
              Tab(icon: Icon(Icons.store)),
              Tab(icon: Icon(Icons.notifications)),

              Tab(
                icon: CircleAvatar(
                  radius: 12,
                  backgroundImage: AssetImage("assets/images/dp.jpg"),
                ),
              ),
            ],
          ),
        ),

        // 🔵 BODY
        body: TabBarView(
          children: [
            _homeTab(),
            const Center(child: Text("Videos")),
            FriendsScreen(),
            MarketplaceScreen(),
            NotificationScreen(),
            MenuScreen(),
          ],
        ),
      ),
    );
  }

  // 🔹 Home Tab Content
  static Widget _homeTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // ✅ What's on your mind
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundImage: AssetImage("assets/images/dp.jpg"),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Align(
                      alignment: Alignment.centerLeft,
                      child: Text("What's on your mind?"),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.photo, color: Colors.green),
              ],
            ),
          ),

          const SizedBox(height: 8),
          // ✅ Stories Section
          Container(
            height: 200,
            color: Colors.white,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: List.generate(6, (index) {
                // 🔥 Story Images List
                final List<String> storyImages = [
                  "assets/images/download.jpg",
                  "assets/images/walter.jpg",
                  "assets/images/beckham.jpg",
                  "assets/images/onam.jpeg",
                  "assets/images/sarvam.jpeg",
                  "assets/images/gold.png",
                ];

                return Container(
                  width: 120,
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                      image: AssetImage(storyImages[index]),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: index == 0
                      ? const Center(
                          child: CircleAvatar(
                            radius: 25,
                            backgroundColor: Colors.blue,
                            child: Icon(Icons.add, color: Colors.white),
                          ),
                        )
                      : const SizedBox(),
                );
              }),
            ),
          ),

          const SizedBox(height: 8),

          // ✅ Example Post
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage("assets/images/bmw.jpg"),
                  ),
                  title: Text(
                    "BMW",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("1h • Public"),
                  trailing: Icon(Icons.more_horiz),
                ),
                const Text(" trending "),
                const SizedBox(height: 10),
                Image.asset("assets/images/bmw.jpg", fit: BoxFit.cover),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("👍 1.2M"),
                    Text("12K Comments"),
                    Text("30K Shares"),
                  ],
                ),
                const Divider(),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(Icons.thumb_up_alt_outlined),
                    Icon(Icons.comment_outlined),
                    Icon(Icons.share_outlined),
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
