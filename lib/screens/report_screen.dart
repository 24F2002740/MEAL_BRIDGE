import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detailed Impact Report"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Your Contribution",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),

            ListTile(
              leading: Icon(Icons.fastfood),
              title: Text("Meals Donated"),
              trailing: Text("120"),
            ),

            ListTile(
              leading: Icon(Icons.people),
              title: Text("People Helped"),
              trailing: Text("95"),
            ),

            ListTile(
              leading: Icon(Icons.volunteer_activism),
              title: Text("Volunteering Hours"),
              trailing: Text("15 hrs"),
            ),
          ],
        ),
      ),
    );
  }
}