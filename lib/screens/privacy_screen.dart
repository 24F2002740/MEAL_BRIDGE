import 'package:flutter/material.dart';

class PrivacyScreen extends StatelessWidget {
   PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy & Security"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Privacy Settings",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),

            ListTile(
              leading: Icon(Icons.lock),
              title: Text("Change Password"),
              subtitle: Text("Update your account password"),
            ),

            ListTile(
              leading: Icon(Icons.visibility),
              title: Text("Profile Visibility"),
              subtitle: Text("Control who can see your profile"),
            ),

            ListTile(
              leading: Icon(Icons.security),
              title: Text("Two-Factor Authentication"),
              subtitle: Text("Add extra security to your account"),
            ),
          ],
        ),
      ),
    );
  }
}