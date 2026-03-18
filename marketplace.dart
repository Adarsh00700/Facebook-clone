import 'package:flutter/material.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Marketplace",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.person_outline, color: Colors.black),
          ),
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔘 Sell & Categories Buttons
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(child: _topButton(Icons.sell, "Sell")),
                  const SizedBox(width: 10),
                  Expanded(child: _topButton(Icons.menu, "Categories")),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 📍 Location + Title
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Today's picks",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.blue, size: 18),
                      SizedBox(width: 4),
                      Text(
                        "Malappuram · 7 km",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🛒 Grid Items
            Container(
              padding: const EdgeInsets.all(8),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return _marketItem(
                    item["image"]!,
                    item["price"]!,
                    item["title"]!,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔘 Top Buttons
  Widget _topButton(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Icon(icon), const SizedBox(width: 8), Text(text)],
      ),
    );
  }

  // 🛒 Market Item Card
  Widget _marketItem(String image, String price, String title) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  price,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final List<Map<String, String>> items = [
  {
    "image": "assets/images/v4.jpg",
    "price": "₹ 45,5000",
    "title": "Ducati panigale v4",
  },
  {
    "image": "assets/images/car.jpg",
    "price": "₹ 69,00000",
    "title": "Porsche 909 ",
  },
  {
    "image": "assets/images/dog.jpg",
    "price": "₹ 100,500",
    "title": "Dogo Argentino",
  },
  {
    "image": "assets/images/rr.jpg",
    "price": "₹ 55,00000",
    "title": "BMW S1000RR",
  },
  {
    "image": "assets/images/iphone.jpg",
    "price": "₹ 27,5000",
    "title": "iPhone 17 Pro max 5tb",
  },
  {
    "image": "assets/images/palace.jpg",
    "price": "₹ 30 Lakhs",
    "title": "palace for rent",
  },
];
