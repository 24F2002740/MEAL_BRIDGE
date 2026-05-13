import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';

import 'edit_profile_screen.dart';
import 'notification_screen.dart';
import 'favorites_screen.dart';
import 'report_screen.dart';
import 'privacy_screen.dart';
import 'help_screen.dart';
import 'settings_screen.dart';
import 'logout_screen.dart';

import '../data/donation_data.dart'; // ✅ IMPORTANT

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [

            // 🔥 HEADER (UNCHANGED)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green, Colors.teal],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => BottomNav()),
                          );
                        },
                        child: _circleBtn(Icons.arrow_back),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SettingsScreen(),
                            ),
                          );
                        },
                        child: _circleBtn(Icons.settings),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.orange,
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Sarah Johnson",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Text(
                    "sarah.johnson@email.com",
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "⭐ Donor • Level 4 Food Hero",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(15),
                children: [

                  // 📊 STATS (UNCHANGED)
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _stat("73", "Meals"),
                            _stat("120+", "People"),
                            _stat("36 kg", "Saved"),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text("Progress to Level 5"),
                        ),
                        const SizedBox(height: 5),
                        LinearProgressIndicator(
                          value: 0.73,
                          backgroundColor: Colors.grey[300],
                          color: Colors.purple,
                        ),
                        const SizedBox(height: 5),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text("73 / 100 meals"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  // 🏅 BADGES (UNCHANGED)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("🏅 Badges Earned",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("3/6 earned"),
                    ],
                  ),

                  const SizedBox(height: 12),

                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    children: [
                      _badge("🌱", "First Donor", "First donation made", true),
                      _badge("🔥", "7-Day Streak", "7 days", true),
                      _badge("🏆", "Food Hero", "50 meals", true),

                      _badge("🌍", "World Changer", "100 meals", false),
                      _badge("⭐", "Star Volunteer", "10 pickups", false),
                      _badge("💎", "Diamond Donor", "500 meals", false),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // 📜 DONATION HISTORY (✅ FIXED ONLY HERE)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("📋 Donation History",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("See all",
                          style: TextStyle(color: Colors.green)),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // ✅ DYNAMIC DATA (MAIN FIX)
                  Column(
                    children: DonationData.donations.map((item) {
                      return _donationCard(
                        item["emoji"]!,
                        item["title"]!,
                        item["subtitle"]!,
                        item["date"]!,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),

                  // ⚙️ SETTINGS (UNCHANGED)
                  _settingTile(Icons.person, "Edit Profile", () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => EditProfileScreen()));
                  }),

                  _settingTile(Icons.notifications, "Notification Settings", () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => NotificationScreen()));
                  }),

                  _settingTile(Icons.favorite, "Favorite NGOs", () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => FavoritesScreen()));
                  }),

                  _settingTile(Icons.bar_chart, "Detailed Impact Report", () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => ReportScreen()));
                  }),

                  _settingTile(Icons.lock, "Privacy & Security", () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => PrivacyScreen()));
                  }),

                  _settingTile(Icons.help, "Help & Support", () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => HelpScreen()));
                  }),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[200],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.all(15),
                    ),
                    onPressed: () {},
                    child: const Text("Log Out"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 HELPERS (UNCHANGED)

  Widget _circleBtn(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: Colors.white24,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white),
    );
  }

  Widget _stat(String number, String label) {
    return Column(
      children: [
        Text(number,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label),
      ],
    );
  }

  Widget _badge(String emoji, String title, String sub, bool unlocked) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: unlocked ? Colors.white : Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 5),
          Text(title,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 11,
                  color: unlocked ? Colors.black : Colors.grey)),
          Text(sub,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 9,
                  color: unlocked ? Colors.grey : Colors.grey.shade400)),
        ],
      ),
    );
  }

  Widget _donationCard(
      String emoji, String title, String sub, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style:
                        const TextStyle(fontWeight: FontWeight.w600)),
                Text(sub,
                    style:
                        const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Column(
            children: [
              Text(date, style: const TextStyle(fontSize: 10)),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text("✓ Delivered",
                    style: TextStyle(
                        fontSize: 10, color: Colors.green)),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _settingTile(IconData icon, String text, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}