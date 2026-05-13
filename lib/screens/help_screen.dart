import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Help & Support")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [

            ListTile(
              title: Text("How to donate food?"),
              subtitle: Text("Use Donate button from home"),
            ),

            ListTile(
              title: Text("Contact Support"),
              subtitle: Text("support@mealbridge.com"),
            ),

          ],
        ),
      ),
    );
  }
}