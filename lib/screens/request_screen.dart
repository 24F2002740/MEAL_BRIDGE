import 'package:flutter/material.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("Request Food 🍽️"),
      ),

      body: Column(
        children: [

          // 🔍 SEARCH BAR
          Container(
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search),
                hintText: "Search location or food type...",
                border: InputBorder.none,
              ),
            ),
          ),

          // 🗺️ MAP PREVIEW
          Container(
            height: 150,
            margin: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on, size: 40, color: Colors.teal),
                  SizedBox(height: 5),
                  Text("Map View"),
                  Text("Tap markers to view details",
                      style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "5 donations nearby",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // 📋 LIST
          Expanded(
            child: ListView(
              children: [
                _card(
                  "Joe's Italian",
                  "Prepared Meals",
                  "50 servings • Expires 4 hours",
                  "0.5 mi",
                ),
                _card(
                  "Sunrise Bakery",
                  "Baked Goods",
                  "30 lbs • Expires Tomorrow",
                  "1.2 mi",
                ),
                _card(
                  "Green Valley",
                  "Vegetables",
                  "20 kg • Fresh",
                  "2.1 mi",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _card(
      String title, String type, String details, String distance) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(child: Icon(Icons.restaurant)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(distance,
                    style: const TextStyle(color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(type, style: TextStyle(color: Colors.grey[600])),
          const SizedBox(height: 5),
          Text(details),
          const SizedBox(height: 5),
          const Text("• Available", style: TextStyle(color: Colors.green)),
        ],
      ),
    );
  }
}