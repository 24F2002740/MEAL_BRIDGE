import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/bottom_nav.dart';
import 'success_screen.dart';
import 'dart:math';

class DonateScreen extends StatefulWidget {
  const DonateScreen({super.key});

  @override
  State<DonateScreen> createState() => _DonateScreenState();
}

class _DonateScreenState extends State<DonateScreen> {
  String foodType = "Cooked Meal";
  String quantity = "10";
  String pickupTime = "1-2 hours";
  String description = "";
  String location = "Bangalore";

  String unit = "portions";
  String freshness = "Fresh";

  // ✅ RANDOM IMAGE LIST
  List<String> foodImages = [
    "https://images.unsplash.com/photo-1604908176997-4315c1d2d3a4",
    "https://images.unsplash.com/photo-1505253213348-cd54c92b37e7",
    "https://images.unsplash.com/photo-1546069901-ba9599a7e63c",
    "https://images.unsplash.com/photo-1553621042-f6e147245754",
    "https://images.unsplash.com/photo-1512058564366-c9e3e0460f3c",
  ];

  // ✅ RANDOM FUNCTION
  String getRandomImage() {
    final random = Random();
    return foodImages[random.nextInt(foodImages.length)];
  }

  // 🔥 FIREBASE SAVE (UPDATED FOR VOLUNTEER SYSTEM)
  Future<void> addDonationToFirebase() async {
    String imageUrl = getRandomImage();

    await FirebaseFirestore.instance.collection('donations').add({
      "name": "User Donation",

      "food": foodType,

      "quantity": int.tryParse(quantity) ?? 0,

      "location": location,

      "description": description,

      "pickupTime": pickupTime,

      "unit": unit,

      "freshness": freshness,

      "imageUrl": imageUrl,

      // ✅ VOLUNTEER SYSTEM FIELDS
      "status": "available",

      "volunteerAssigned": false,

      "volunteerName": "",

      // ✅ TIME
      "timestamp": FieldValue.serverTimestamp(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // HEADER
            Container(
              padding: const EdgeInsets.only(
                top: 55,
                left: 20,
                right: 20,
                bottom: 25,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF2E7D32),
                    Color(0xFF66BB6A),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Row(
                children: [

                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BottomNav(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(width: 10),

                  const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Donate Food 🍱",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        "Every portion counts",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(
                    "⚡ Quick Donate Templates",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // FOOD TYPE
                  _inputTile(
                    Icons.restaurant,
                    "Food Type",
                    foodType,
                    () {
                      _showDialog(
                        "Food Type",
                        [
                          "Cooked Meal",
                          "Raw Food",
                          "Packed Food"
                        ],
                        (value) {
                          setState(() => foodType = value);
                        },
                      );
                    },
                  ),

                  // QUANTITY + UNIT
                  Container(
                    margin:
                        const EdgeInsets.only(bottom: 12),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(18),
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Row(
                          children: [

                            const Icon(
                              Icons.inventory,
                              color: Colors.green,
                            ),

                            const SizedBox(width: 12),

                            const Expanded(
                              child: Text("Quantity"),
                            ),

                            GestureDetector(
                              onTap: _showNumberInput,

                              child: Text(
                                quantity,
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            _unitButton("portions"),
                            _unitButton("kg"),
                            _unitButton("packs"),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // PICKUP TIME
                  _inputTile(
                    Icons.access_time,
                    "Pickup Time",
                    pickupTime,
                    () {
                      _showDialog(
                        "Pickup Time",
                        [
                          "1-2 hours",
                          "3-4 hours",
                          "5+ hours"
                        ],
                        (value) {
                          setState(
                              () => pickupTime = value);
                        },
                      );
                    },
                  ),

                  // DESCRIPTION
                  _inputTile(
                    Icons.description,
                    "Description",
                    description.isEmpty
                        ? "Add details here"
                        : description,
                    () {
                      _showTextInput();
                    },
                  ),

                  // LOCATION
                  _inputTile(
                    Icons.location_on,
                    "Location",
                    location,
                    () {},
                  ),

                  const SizedBox(height: 20),

                  // POST BUTTON
                  Container(
                    width: double.infinity,
                    height: 55,

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF43A047),
                          Color(0xFF2E7D32),
                        ],
                      ),

                      borderRadius:
                          BorderRadius.circular(30),
                    ),

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.transparent,

                        shadowColor:
                            Colors.transparent,
                      ),

                      onPressed: () async {

                        await addDonationToFirebase();

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const SuccessScreen(),
                          ),
                        );
                      },

                      child: const Text(
                        "🚀 Post Donation",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // UNIT BUTTON
  Widget _unitButton(String value) {

    bool isSelected = unit == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          unit = value;
        });
      },

      child: Container(
        margin: const EdgeInsets.only(right: 8),

        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),

        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green
              : Colors.grey.shade200,

          borderRadius:
              BorderRadius.circular(12),
        ),

        child: Text(
          value,

          style: TextStyle(
            color: isSelected
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }

  // INPUT TILE
  Widget _inputTile(
    IconData icon,
    String title,
    String value,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.only(bottom: 12),

        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(18),
        ),

        child: Row(
          children: [

            Icon(
              icon,
              color: Colors.green,
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(title),
            ),

            Text(
              value,
              style:
                  const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // DIALOG
  void _showDialog(
    String title,
    List<String> options,
    Function(String) onSelect,
  ) {
    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        title: Text(title),

        content: Column(
          mainAxisSize: MainAxisSize.min,

          children: options.map((e) {
            return ListTile(
              title: Text(e),

              onTap: () {
                onSelect(e);
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  // QUANTITY INPUT
  void _showNumberInput() {

    TextEditingController controller =
        TextEditingController(text: quantity);

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        title: const Text("Enter Quantity"),

        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
        ),

        actions: [

          TextButton(
            onPressed: () {
              setState(() {
                quantity = controller.text;
              });

              Navigator.pop(context);
            },

            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  // DESCRIPTION INPUT
  void _showTextInput() {

    TextEditingController controller =
        TextEditingController(text: description);

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        title: const Text("Description"),

        content: TextField(
          controller: controller,
          maxLines: 3,
        ),

        actions: [

          TextButton(
            onPressed: () {
              setState(() {
                description = controller.text;
              });

              Navigator.pop(context);
            },

            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}