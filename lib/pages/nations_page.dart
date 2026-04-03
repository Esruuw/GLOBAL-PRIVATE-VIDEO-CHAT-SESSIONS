import 'package:flutter/material.dart';

class NationsPage extends StatelessWidget {
  const NationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final countries = [
      "United States",
      "Monaco",
      "Luxembourg",
      "Bermuda",
      "Norway",
      "Australia",
      "United Kingdom",
      "France",
      "Germany",
      "Japan",
      "Canada",
      "Switzerland",
      "Netherlands",
      "Sweden",
      "Denmark",
      "Finland",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Search Nations"),
      centerTitle: true,
      ),
      body: Container(
        // decoration: const BoxDecoration(
        //   image: DecorationImage(
        //     image: AssetImage("assets/bg.png"), // your background image
        //     fit: BoxFit.cover,
        //   ),
        // ),
        child: Column(
          children: [
            // Search TextField
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search WorldWide...",
                  hintStyle: const TextStyle(
                    color: Colors.black, // hint text color
                    fontWeight: FontWeight.w400,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.8), // readable on background
                ),
              ),
            ),

            // Countries List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: countries.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color.fromARGB(255, 107, 109, 109), // card color
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      title: Text(countries[index]),
                      trailing: const Icon(Icons.arrow_forward),
                      onTap: () {
                        Navigator.pushNamed(context, '/welcome'); // next page
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
