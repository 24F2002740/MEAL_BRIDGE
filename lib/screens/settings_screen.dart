import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';
import 'notification_screen.dart';
import 'favorites_screen.dart';
import 'report_screen.dart';
import 'privacy_screen.dart';
import 'help_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings ⚙️")),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          _tile(context, Icons.person, "Edit Profile", const EditProfileScreen()),
          _tile(context, Icons.notifications, "Notification Settings", const NotificationScreen()),
          _tile(context, Icons.favorite, "Favorite NGOs", const FavoritesScreen()),
          _tile(context, Icons.bar_chart, "Detailed Impact Report", ReportScreen()),
          _tile(context, Icons.lock, "Privacy & Security", PrivacyScreen()),
          _tile(context, Icons.help, "Help & Support", const HelpScreen()),
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, IconData icon, String text, Widget page) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(text),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}