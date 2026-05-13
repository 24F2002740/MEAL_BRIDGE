import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite NGOs")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.favorite, color: Colors.red),
            title: Text("Hope Shelter"),
          ),
          ListTile(
            leading: Icon(Icons.favorite, color: Colors.red),
            title: Text("City Food Bank"),
          ),
        ],
      ),
    );
  }
}