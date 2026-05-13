import 'package:flutter/material.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Column(
          children: [

            // 🔥 TOP MAP UI
            Container(
              height: 280,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [

                  // 📍 Fake map pins
                  Positioned(
                    top: 60,
                    left: 80,
                    child: _mapPin(),
                  ),
                  Positioned(
                    top: 120,
                    right: 100,
                    child: _mapPin(),
                  ),
                  Positioned(
                    bottom: 40,
                    left: 140,
                    child: _mapPin(),
                  ),

                  // 🔙 Back button
                  Positioned(
                    top: 15,
                    left: 15,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),

                  // 📍 Title
                  const Positioned(
                    bottom: 15,
                    left: 20,
                    child: Text(
                      "Nearby Donations",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 🔥 LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  _donationCard(
                    "Green Garden Café",
                    "Pasta & Salads • 15 portions",
                    "0.8 km",
                    Colors.red,
                    "URGENT",
                  ),
                  _donationCard(
                    "The Baker's House",
                    "Bread & Pastries • 30 items",
                    "1.2 km",
                    Colors.orange,
                    "Expiring",
                  ),
                  _donationCard(
                    "Fresh Market",
                    "Vegetables • 5 kg",
                    "2.1 km",
                    Colors.green,
                    "Fresh",
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // 📍 PIN
  Widget _mapPin() {
    return const Icon(
      Icons.location_on,
      color: Colors.white,
      size: 32,
    );
  }

  // 🧾 CARD
  Widget _donationCard(
      String title,
      String subtitle,
      String distance,
      Color statusColor,
      String status,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Row(
        children: [

          // 📍 ICON
          const CircleAvatar(
            backgroundColor: Color(0xFFE8F5E9),
            child: Icon(Icons.location_on, color: Colors.green),
          ),

          const SizedBox(width: 12),

          // TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: TextStyle(color: Colors.grey[600])),
                const SizedBox(height: 4),
                Text(distance,
                    style: const TextStyle(color: Colors.green)),
              ],
            ),
          ),

          // STATUS
          Container(
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
    );
  }
}