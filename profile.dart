/// 🔹 Shortcuts Horizontal List
library;

import 'package:facebook/loginscreen.dart';
import 'package:flutter/material.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔹 Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Menu",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.settings_outlined),
                        SizedBox(width: 15),
                        Icon(Icons.search),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// 🔹 Profile Card
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 25,
                        backgroundImage: AssetImage("assets/images/dp.jpg"),
                      ),
                      const SizedBox(width: 15),
                      const Expanded(
                        child: Text(
                          "Adarsh",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Stack(
                        children: [
                          const CircleAvatar(
                            radius: 18,
                            backgroundImage: AssetImage("assets/images/rr.jpg"),
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: const Text(
                                "9+",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.keyboard_arrow_down),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔹 Shortcuts Title
                const Text(
                  "Your shortcuts",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 15),
                SizedBox(
                  height: 90,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: List.generate(
                      3,
                      (index) => Container(
                        width: 70,
                        margin: const EdgeInsets.only(right: 15),
                        child: Column(
                          children: [
                            Container(
                              height: 60,
                              width: 60,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                image: const DecorationImage(
                                  image: AssetImage(
                                    "assets/images/lakshmi.jpg",
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text("Page", overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔹 Grid Menu
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 3,
                  children: const [
                    MenuItem(icon: Icons.video_library, title: "Reels"),
                    MenuItem(icon: Icons.people, title: "Friends (66 online)"),
                    MenuItem(
                      icon: Icons.dashboard,
                      title: "Professional dashboard",
                    ),
                    MenuItem(icon: Icons.access_time, title: "Memories"),
                    MenuItem(icon: Icons.bookmark_border, title: "Saved"),
                    MenuItem(icon: Icons.group, title: "Groups"),
                    MenuItem(icon: Icons.storefront, title: "Marketplace"),
                    MenuItem(icon: Icons.rss_feed, title: "Feeds"),
                  ],
                ),

                const SizedBox(height: 20),

                /// 🔹 See More Button
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "See more",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),

                const SizedBox(height: 20),

                /// 🔹 Expandable Sections
                const ExpansionTile(
                  title: Text("Help and support"),
                  leading: Icon(Icons.help_outline),
                ),
                const ExpansionTile(
                  title: Text("Settings and privacy"),
                  leading: Icon(Icons.settings),
                ),
                const ExpansionTile(
                  title: Text("Professional access"),
                  leading: Icon(Icons.account_box_outlined),
                ),
                const ExpansionTile(
                  title: Text("Also from Meta"),
                  leading: Icon(Icons.grid_view),
                ),

                const SizedBox(height: 20),

                /// 🔹 Logout Button
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      const Color.fromARGB(255, 211, 206, 206),
                    ),

                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                      (route) => false,
                    );
                  },
                  child: Center(
                    child: const Text(
                      "                                                  Log out                                                    ",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 🔹 Reusable Grid Item Widget
class MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const MenuItem({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 10),
          Expanded(child: Text(title, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
