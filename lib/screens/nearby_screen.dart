import 'package:flutter/material.dart';

class NearbyScreen extends StatelessWidget {
  const NearbyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text("Nearby Donations"),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // ✅ BACK WORKING
          },
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          DonationCard(
            title: "Green Garden Café",
            items: "15 portions",
            distance: "0.8 km",
          ),
          DonationCard(
            title: "Baker's House",
            items: "30 items",
            distance: "1.2 km",
          ),
          DonationCard(
            title: "Food Hub NGO",
            items: "50 meals",
            distance: "2.0 km",
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🔥 DONATION CARD
////////////////////////////////////////////////////////////

class DonationCard extends StatelessWidget {
  final String title;
  final String items;
  final String distance;

  const DonationCard({
    super.key,
    required this.title,
    required this.items,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8),
        ],
      ),
      child: Row(
        children: [
          // 🔹 ICON BOX
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.restaurant, color: Colors.green),
          ),

          const SizedBox(width: 10),

          // 🔹 TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(items),
                const SizedBox(height: 4),
                Text(
                  distance,
                  style: const TextStyle(color: Colors.blue),
                ),
              ],
            ),
          ),

          // 🔹 BUTTON
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Request Sent ✅")),
              );
            },
            child: const Text("Request"),
          ),
        ],
      ),
    );
  }
}