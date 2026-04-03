import 'package:flutter/material.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  String selectedCategory = "Select Categories";
  String selectedSubCategory = "Technology";
  bool isPaid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🌌 Background
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/bg.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🌟 Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.menu, color: Colors.white),
                      const Text(
                        "CREATE POST",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, color: Colors.black),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// Card Container
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Title
                        const Text("Title",
                            style: TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),
                        _inputField("Title..."),

                        const SizedBox(height: 16),

                        /// Description
                        const Text("Description",
                            style: TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),
                        _inputField("Write details about your video chat topic...",
                            maxLines: 3),

                        const SizedBox(height: 16),

                        /// Categories Dropdown
                        const Text("Categories",
                            style: TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: DropdownButton<String>(
                            value: selectedCategory,
                            isExpanded: true,
                            underline: const SizedBox(),
                            items: ["Select Categories", "Tech", "Business"]
                                .map((e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedCategory = value!;
                              });
                            },
                          ),
                        ),

                        const SizedBox(height: 16),

                        /// Sub Categories
                        const Text("Sub Categories",
                            style: TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),

                        _radioItem("Technology"),
                        _radioItem("Business"),
                        _radioItem("Love Story"),

                        const SizedBox(height: 16),

                        /// Upload Image
                        const Text("Upload Image",
                            style: TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),

                        Row(
                          children: [
                            Expanded(child: _uploadBox()),
                            const SizedBox(width: 10),
                            Expanded(child: _uploadBox()),
                          ],
                        ),

                        const SizedBox(height: 16),

                        /// Location
                        const Text("Location",
                            style: TextStyle(color: Colors.white)),
                        const SizedBox(height: 8),
                        _inputField("Addis Abeba, Ethiopia",
                            icon: Icons.location_on),

                        const SizedBox(height: 10),
                        _inputField("Send To(User name)",
                            icon: Icons.person),

                        const SizedBox(height: 16),

                        /// Price Section
                        const Text("Video Meet Price",
                            style: TextStyle(color: Colors.white)),
                        const SizedBox(height: 5),
                        const Text(
                          "\$2 per video chat",
                          style: TextStyle(color: Colors.white70),
                        ),
                        const Text(
                          "Notify when someone purchases me a video meet",
                          style: TextStyle(color: Colors.white54),
                        ),

                        Row(
                          children: [
                            Row(
                              children: [
                                Radio(
                                  value: true,
                                  groupValue: isPaid,
                                  onChanged: (val) {
                                    setState(() {
                                      isPaid = true;
                                    });
                                  },
                                ),
                                const Text("Yes",
                                    style: TextStyle(color: Colors.white)),
                              ],
                            ),
                            Row(
                              children: [
                                Radio(
                                  value: false,
                                  groupValue: isPaid,
                                  onChanged: (val) {
                                    setState(() {
                                      isPaid = false;
                                    });
                                  },
                                ),
                                const Text("No",
                                    style: TextStyle(color: Colors.white)),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// Post Button
                        Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.purple, Colors.deepPurple],
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: const Center(
                            child: Text(
                              "POST NOW",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 Input Field Widget
  Widget _inputField(String hint,
      {int maxLines = 1, IconData? icon}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        prefixIcon: icon != null ? Icon(icon) : null,
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  /// 🔹 Radio Item
  Widget _radioItem(String title) {
    return Row(
      children: [
        Radio<String>(
          value: title,
          groupValue: selectedSubCategory,
          onChanged: (val) {
            setState(() {
              selectedSubCategory = val!;
            });
          },
        ),
        Text(title, style: const TextStyle(color: Colors.white)),
      ],
    );
  }

  /// 🔹 Upload Box
  Widget _uploadBox() {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add),
          Text("Upload Image"),
        ],
      ),
    );
  }
}