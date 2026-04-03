import 'package:flutter/material.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/galaxyy.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),

              // 🔍 Search + Profile
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const TextField(
                          decoration: InputDecoration(
                            icon: Icon(Icons.search),
                            hintText: "Search Here!",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.person),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // 🔘 Menu Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _menuItem(Icons.public, "Global", false),
                    _menuItem(Icons.home, "Home", false),
                    _menuItem(Icons.category, "Category", true),
                    _menuItem(Icons.shopping_basket, "Cart", false),
                    _menuItem(Icons.access_time, "Post", false),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // 📢 Info Box
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  "SEARCH BY PHONE, LOCATION, USERNAME OR USER ID. "
                  "LEAVE A VOICE INTRO AND SCHEDULE A VIDEO MEET.",
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "12 results found",
                style: TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 10),

              // 📦 Cards Grid
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: 6,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    return _cardItem();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔘 Menu Button
  Widget _menuItem(IconData icon, String title, bool selected) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: selected ? Colors.yellow.shade700 : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.black),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  // 📦 Card Item
  Widget _cardItem() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade600,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ❤️ Favorite
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "John Doe",
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.favorite, color: Colors.red),
            ],
          ),

          const Text(
            "Personal Business",
            style: TextStyle(color: Colors.white70),
          ),
          const Text(
            "Addis Abeba",
            style: TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 10),

          const Text(
            "Use the visual style of the last page card "
            "Use the visual style of the last page card",
            style: TextStyle(color: Colors.white),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),

          const Spacer(),

          const Align(
            alignment: Alignment.bottomRight,
            child: Text(
              "\$2PV",
              style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
