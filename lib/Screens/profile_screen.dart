import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () {
              // settings
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🔹 Profile header
            const SizedBox(height: 10),
            Center(
              child: CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=5",
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Saddam Khoso",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "saddamkhoso203@gmail.com",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // 🔹 Yellow Ride Summary Card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.yellow[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _StatBox(label: "Rides", value: "124"),
                  _StatBox(label: "Points", value: "540"),
                  _StatBox(label: "Rating", value: "4.8⭐"),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // 🔹 Profile Options
            _profileTile(
              icon: Icons.history,
              title: "Ride History",
              onTap: () {},
            ),
            _profileTile(
              icon: Icons.payment_outlined,
              title: "Payment Methods",
              onTap: () {},
            ),
            _profileTile(
              icon: Icons.card_giftcard_outlined,
              title: "Promo Codes",
              onTap: () {},
            ),
            _profileTile(
              icon: Icons.notifications_outlined,
              title: "Notifications",
              onTap: () {},
            ),
            _profileTile(
              icon: Icons.help_outline,
              title: "Help Center",
              onTap: () {},
            ),
            _profileTile(
              icon: Icons.info_outline,
              title: "About T-ide",
              onTap: () {},
            ),
            const SizedBox(height: 25),

            // 🔹 Logout Button
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout, color: Colors.black),
              label: const Text(
                "Logout",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow[600],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Helper Widgets ----------

  static Widget _profileTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          leading: Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.black),
          ),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ),
        Divider(color: Colors.grey.shade200, thickness: 1, height: 0),
      ],
    );
  }
}

// ---------- Small Reusable Stat Box ----------
class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
        ),
      ],
    );
  }
}
