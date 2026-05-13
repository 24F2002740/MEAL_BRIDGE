import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/bottom_nav.dart';

class VolunteerScreen extends StatefulWidget {
  const VolunteerScreen({super.key});

  @override
  State<VolunteerScreen> createState() => _VolunteerScreenState();
}

class _VolunteerScreenState extends State<VolunteerScreen> {
  int selectedMode = 0;
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      body: Column(
        children: [
          _header(),
          _tabs(),
          Expanded(child: _pickupList()),
        ],
      ),
    );
  }

////////////////////////////////////////////////////////////
/// 🔥 HEADER
////////////////////////////////////////////////////////////

  Widget _header() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 40, 16, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepOrange, Colors.orange],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔙 BACK BUTTON
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => BottomNav()),
                  );
                },
              ),

              const SizedBox(width: 10),

              const Text(
                "Volunteer Hub 🤝",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          const Text(
            "Pick up & deliver food to those in need",
            style: TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 15),

          /// 🚲 MODE
          Row(
            children: [
              const Text(
                "Mode:",
                style: TextStyle(color: Colors.white),
              ),

              const SizedBox(width: 10),

              _modeChip("Bike", 0),
              _modeChip("Car", 1),
              _modeChip("Walk", 2),
            ],
          ),

          const SizedBox(height: 20),

          /// 📊 LEVEL CARD
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: Colors.orange.shade200.withOpacity(0.3),
              borderRadius: BorderRadius.circular(15),
            ),

            child: Column(
              children: [

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: const [
                    Text(
                      "Level 4: Hunger Hero",
                      style: TextStyle(color: Colors.white),
                    ),

                    Text(
                      "340 / 500 pts",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                const LinearProgressIndicator(
                  value: 0.7,
                  backgroundColor: Colors.white24,
                  color: Colors.white,
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,

                  children: const [
                    _Badge("🌱", "First Rescue"),
                    _Badge("🚴", "10 Pickups"),
                    _Badge("⭐", "Hunger Hero"),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

////////////////////////////////////////////////////////////
/// 🔘 MODE CHIP
////////////////////////////////////////////////////////////

  Widget _modeChip(String text, int index) {

    bool selected = selectedMode == index;

    return GestureDetector(
      onTap: () {
        setState(() => selectedMode = index);
      },

      child: Container(
        margin: const EdgeInsets.only(right: 8),

        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),

        decoration: BoxDecoration(
          color: selected
              ? Colors.white
              : Colors.white24,

          borderRadius:
              BorderRadius.circular(20),
        ),

        child: Text(
          text,

          style: TextStyle(
            color: selected
                ? Colors.orange
                : Colors.white,
          ),
        ),
      ),
    );
  }

////////////////////////////////////////////////////////////
/// 🔘 TABS
////////////////////////////////////////////////////////////

  Widget _tabs() {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Row(
        children: [
          _tabButton("Available", 0),
          _tabButton("My Pickups", 1),
        ],
      ),
    );
  }

  Widget _tabButton(String text, int index) {

    bool selected = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() => selectedTab = index);
      },

      child: Container(
        margin: const EdgeInsets.only(right: 10),

        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: selected
              ? Colors.orange
              : Colors.grey.shade200,

          borderRadius:
              BorderRadius.circular(20),
        ),

        child: Text(
          text,

          style: TextStyle(
            color: selected
                ? Colors.white
                : Colors.black54,
          ),
        ),
      ),
    );
  }

////////////////////////////////////////////////////////////
/// 📦 FIREBASE LIST
////////////////////////////////////////////////////////////

  Widget _pickupList() {

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('donations')
          .where(
            'status',
            isEqualTo: selectedTab == 0
                ? 'available'
                : 'assigned',
          )
          .orderBy(
            'timestamp',
            descending: true,
          )
          .snapshots(),

      builder: (context, snapshot) {

        // LOADING
        if (snapshot.connectionState ==
            ConnectionState.waiting) {

          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // EMPTY
        if (!snapshot.hasData ||
            snapshot.data!.docs.isEmpty) {

          return const Center(
            child: Text("No pickups available"),
          );
        }

        final docs = snapshot.data!.docs;

        return ListView(
          children: [

            // URGENT CARD
            if (selectedTab == 0)
              _urgentCard(),

            // FIREBASE CARDS
            ...docs.map((doc) {

              final data =
                  doc.data() as Map<String, dynamic>;

              return _pickupCard(
                doc.id,
                data['food'] ?? "Food Donation",
                "${data['quantity'] ?? 0} ${data['unit'] ?? ''}",
                data['freshness'] ?? "Fresh",
              );

            }).toList(),
          ],
        );
      },
    );
  }

////////////////////////////////////////////////////////////
/// 🚨 URGENT
////////////////////////////////////////////////////////////

  Widget _urgentCard() {
    return Container(
      margin: const EdgeInsets.all(16),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        border:
            Border.all(color: Colors.red.shade200),

        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Column(
        children: [

          const Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

            children: [

              Text(
                "⚡ Urgent Rescue Needed",
                style: TextStyle(color: Colors.red),
              ),

              Text(
                "Food expiring soon",
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),

          const SizedBox(height: 10),

          _pickupDetails(
            "Buffet Leftovers",
            "+100 pts",
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,

              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(20),
              ),
            ),

            onPressed: () {
              _showSnack(
                  "Urgent Pickup Accepted!");
            },

            child: const Text(
              "⚡ Accept Urgent Pickup",
            ),
          )
        ],
      ),
    );
  }

////////////////////////////////////////////////////////////
/// 📦 FIREBASE CARD
////////////////////////////////////////////////////////////

  Widget _pickupCard(
    String docId,
    String title,
    String subtitle,
    String freshness,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(20),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.orange.shade100,

                  borderRadius:
                      BorderRadius.circular(12),
                ),

                child: const Icon(
                  Icons.fastfood,
                  color: Colors.orange,
                ),
              ),

              const SizedBox(width: 10),

              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    title,

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    subtitle,

                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),

                decoration: BoxDecoration(
                  color: Colors.green.shade100,

                  borderRadius:
                      BorderRadius.circular(20),
                ),

                child: Text(
                  freshness,

                  style: const TextStyle(
                    color: Colors.green,
                  ),
                ),
              )
            ],
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedTab == 0
                    ? Colors.orange
                    : Colors.green,
              ),

              onPressed: () async {

                // ACCEPT PICKUP
                if (selectedTab == 0) {

                  await FirebaseFirestore.instance
                      .collection('donations')
                      .doc(docId)
                      .update({

                    "status": "assigned",

                    "volunteerAssigned": true,

                    "volunteerName":
                        "Volunteer User",
                  });

                  _showSnack(
                    "Pickup Accepted!",
                  );
                }

                // DELIVERED
                else {

                  await FirebaseFirestore.instance
                      .collection('donations')
                      .doc(docId)
                      .update({

                    "status": "delivered",
                  });

                  _showSnack(
                    "Donation Delivered!",
                  );
                }
              },

              child: Text(
                selectedTab == 0
                    ? "🤝 Accept Pickup"
                    : "✅ Mark Delivered",
              ),
            ),
          ),
        ],
      ),
    );
  }

////////////////////////////////////////////////////////////
/// 📄 DETAILS
////////////////////////////////////////////////////////////

  Widget _pickupDetails(
    String title,
    String points,
  ) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Text(
          title,

          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        const Text(
          "Pickup from: Cafe → Deliver to: NGO",
        ),

        Text(
          points,

          style: const TextStyle(
            color: Colors.green,
          ),
        ),
      ],
    );
  }

////////////////////////////////////////////////////////////
/// 🔔 SNACK
////////////////////////////////////////////////////////////

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🏅 BADGE
////////////////////////////////////////////////////////////

class _Badge extends StatelessWidget {

  final String emoji;
  final String text;

  const _Badge(this.emoji, this.text);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text(
          emoji,
          style: const TextStyle(fontSize: 20),
        ),

        Text(
          text,

          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}