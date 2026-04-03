import 'package:flutter/material.dart';

import 'feed_page.dart';
import 'post_detail_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register or Login"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // back button
          },
        ),
        backgroundColor: Colors.black.withOpacity(0.6),
        elevation: 0,
      ),
      extendBodyBehindAppBar: true, // makes appbar overlay on background
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/galaxyy.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 100),

              // 🌍 Logo + Title
              Column(
                children: const [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage("assets/globe.png"),
                  ),
                  SizedBox(height: 10),
                  // Text(
                  //   "GLOBAL\nzz...VMAILS",
                  //   textAlign: TextAlign.center,
                  //   style: TextStyle(
                  //     color: Colors.white,
                  //     fontSize: 20,
                  //     fontWeight: FontWeight.bold,
                  //   ),
                  // ),
                ],
              ),

              const SizedBox(height: 20),

              // 📢 Description
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "YOU HAVE FREEDOM TO POST\nA PRIVATE VIDEO CHAT GLOBALLY\n\n"
                  "PLEASE SAVE TO PHONE HOME SCREEN AND ALWAYS RE-CHECK YOUR ACCOUNT",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ),

              const SizedBox(height: 20),

              // 🎥 Video Preview
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Image.asset("assets/galaxy.jpg", height: 110, fit: BoxFit.cover),
                    const SizedBox(height: 10),
                    const Text(
                      "Welcome Voice Message",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 📜 Rules
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "Rules To Forum",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text("1. Send free voice message but meet your post mates first",
                        style: TextStyle(color: Colors.white)),
                    Text("2. Long term post, picture and video meet relations application",
                        style: TextStyle(color: Colors.white)),
                    Text("3. Private personal video only, no picture nudity",
                        style: TextStyle(color: Colors.white)),
                    Text("4. Respect the opposite user",
                        style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🧾 Form
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Text(
                      "CREATE / SAVE YOUR ACCOUNT",
                      style: TextStyle(color: Colors.white),
                    ),

                    
                    const SizedBox(height: 10),

                    _buildInput("Phone number"),
                    _buildInput("User name-User number"),
                    _buildInput("Date of Birth"),
                    _buildInput("Enter PIN"),

                    const SizedBox(height: 10),

                    // 🔘 Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text("SEND OTP"),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // 🔢 OTP boxes
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                 SizedBox(
  width: double.infinity,
  child: ElevatedButton(
   onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const FeedPage(),
    ),
  );
},

    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.purple,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    child: const Text("I AGREE & SAVE ACCOUNT"),
  ),
),


                    const SizedBox(height: 10),

                    const Text(
                      "Pressing this will save your account information.",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildInput(String hint) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.black),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
