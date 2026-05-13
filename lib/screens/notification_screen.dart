import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  bool donation = true;
  bool pickup = true;
  bool messages = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: Column(
        children: [

          SwitchListTile(
            title: const Text("Donation Updates"),
            value: donation,
            onChanged: (val) => setState(() => donation = val),
          ),

          SwitchListTile(
            title: const Text("Pickup Alerts"),
            value: pickup,
            onChanged: (val) => setState(() => pickup = val),
          ),

          SwitchListTile(
            title: const Text("Messages"),
            value: messages,
            onChanged: (val) => setState(() => messages = val),
          ),
        ],
      ),
    );
  }
}