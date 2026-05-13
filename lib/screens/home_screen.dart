import 'package:flutter/material.dart';
import 'map_screen.dart';
import 'donate_screen.dart';
import 'volunteer_screen.dart';
import 'chat_screen.dart';
import 'request_screen.dart';
import 'notification_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeScreen extends StatelessWidget {

  // 🔥 FOOD TYPE IMAGES
  static final Map<String, String> foodTypeImages = {
    "Cooked Meal":
        "https://images.unsplash.com/photo-1504674900247-0877df9cc836",

    "Packed Food":
        "https://images.unsplash.com/photo-1525351484163-7529414344d8",

    "Vegetables":
        "https://images.unsplash.com/photo-1540420773420-3366772f4999",

    "Bakery":
        "https://images.unsplash.com/photo-1509440159596-0249088772ff",

    "Default":
        "https://images.unsplash.com/photo-1490645935967-10de6ba17061",
  };

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.chat),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ChatScreen()),
          );
        },
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // 🔥 HEADER
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 90),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF43A047), Color(0xFF2E7D32)],
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "GOOD MORNING 👋",
                              style: TextStyle(color: Colors.white70),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "Let’s Share Food ❤️",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const NotificationScreen(),
                              ),
                            );
                          },

                          child: Stack(
                            children: [

                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.notifications,
                                  color: Colors.white,
                                ),
                              ),

                              Positioned(
                                right: 2,
                                top: 2,
                                child: Container(
                                  height: 8,
                                  width: 8,
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    bottom: -40,
                    left: 15,
                    right: 15,
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),

                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),

                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceAround,

                        children: [
                          _stat(
                            Icons.fastfood,
                            "12,480",
                            "Meals Saved Today",
                            Colors.green,
                          ),

                          _stat(
                            Icons.inventory,
                            "3,200",
                            "This Week",
                            Colors.orange,
                          ),

                          _stat(
                            Icons.people,
                            "8,950",
                            "People Fed",
                            Colors.blue,
                          ),

                          _stat(
                            Icons.eco,
                            "1,250",
                            "Volunteers",
                            Colors.purple,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 70),

              // 🔥 QUICK ACTIONS
              _title("Quick Actions"),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,

                children: [

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DonateScreen(),
                        ),
                      );
                    },

                    child: _action(
                      Icons.card_giftcard,
                      "Donate Food",
                      Colors.green,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RequestScreen(),
                        ),
                      );
                    },

                    child: _action(
                      Icons.handshake,
                      "Request Food",
                      Colors.orange,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MapScreen(),
                        ),
                      );
                    },

                    child: _action(
                      Icons.location_on,
                      "Nearby Donations",
                      Colors.blue,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const VolunteerScreen(),
                        ),
                      );
                    },

                    child: _action(
                      Icons.restaurant,
                      "Volunteer Pickup",
                      Colors.purple,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🔥 DONATIONS TITLE
              _title("Nearby Donations"),

              const SizedBox(height: 10),

              // 🔥 FIREBASE STREAM
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('donations')
                    .orderBy(
                      'timestamp',
                      descending: true,
                    )
                    .snapshots(),

                builder: (context, snapshot) {

                  // ⏳ LOADING
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {

                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: CircularProgressIndicator(),
                    );
                  }

                  // ❌ EMPTY
                  if (!snapshot.hasData ||
                      snapshot.data!.docs.isEmpty) {

                    return const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Text("No donations yet"),
                      ),
                    );
                  }

                  final docs = snapshot.data!.docs;

                  return Column(
                    children: docs.map((doc) {

                      final data =
                          doc.data() as Map<String, dynamic>;

                      // 🔥 FOOD TYPE
                      final foodType =
                          data['food'] ?? "Default";

                      // 🔥 IMAGE BASED ON FOOD TYPE
                      final image =
                          foodTypeImages[foodType] ??
                          foodTypeImages["Default"]!;

                      return _donationCard(
                        data['name'] ?? "No Name",

                        "${data['food'] ?? ''} • ${data['quantity'] ?? 0} ${data['unit'] ?? ''}",

                        data['location'] ?? "",

                        "AVAILABLE",

                        Colors.green,

                        image,
                      );

                    }).toList(),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 🔥 SECTION TITLE
  static Widget _title(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),

      child: Align(
        alignment: Alignment.centerLeft,

        child: Text(
          text,

          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // 🔥 STATS
  static Widget _stat(
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [

        CircleAvatar(
          radius: 20,
          backgroundColor:
              color.withOpacity(0.15),

          child: Icon(
            icon,
            color: color,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          value,

          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 2),

        SizedBox(
          width: 70,

          child: Text(
            label,

            textAlign: TextAlign.center,

            style: const TextStyle(fontSize: 10),
          ),
        ),
      ],
    );
  }

  // 🔥 QUICK ACTION BUTTON
  static Widget _action(
    IconData icon,
    String text,
    Color color,
  ) {
    return Column(
      children: [

        Container(
          padding: const EdgeInsets.all(15),

          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(15),
          ),

          child: Icon(
            icon,
            color: color,
          ),
        ),

        const SizedBox(height: 5),

        SizedBox(
          width: 80,

          child: Text(
            text,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  // 🔥 DONATION CARD
  static Widget _donationCard(
    String title,
    String subtitle,
    String location,
    String status,
    Color color,
    String image,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 8,
      ),

      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        children: [

          // 🔥 IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(12),

            child: Image.network(
              image,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 10),

          // 🔥 TEXT
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  title,

                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  subtitle,

                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  location,

                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // 🔥 STATUS
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),

            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Row(
              children: [

                Icon(
                  Icons.check_circle,
                  color: color,
                  size: 14,
                ),

                const SizedBox(width: 4),

                Text(
                  status,

                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}