import 'package:flutter/material.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      "Public Video Meet Forums",
      "Professional for Video Meeting",
      "Long Term Dating",
      "Building Friendships",
      "Business",
      "Music",
      "Gaming",
      "Meeting Travelers",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Categories"),
      centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background image
          // Positioned.fill(
          //   // child: Image.asset(
          //   //   // 'assets/bg22.png', // replace with your image path
          //   //   // fit: BoxFit.cover,
          //   // ),
          // ),
          // List of categories
          ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return Card(
                color: const Color.fromARGB(255, 177, 173, 173).withOpacity(0.8), // slight transparency
                child: ListTile(
                  title: Text(categories[index]),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.pushNamed(context, '/nations');
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
