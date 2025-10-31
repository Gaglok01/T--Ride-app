import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/user.png'),
                    radius: 28,
                  ),
                  SizedBox(width: 12),
                  Text("John Doe",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 24),
              drawerItem(Icons.payment, "Payments"),
              drawerItem(Icons.history, "Ride History"),
              drawerItem(Icons.notifications, "Notifications"),
              drawerItem(Icons.settings, "Settings"),
              drawerItem(Icons.support, "Support"),
              const Spacer(),
              const Divider(color: Colors.white24),
              drawerItem(Icons.logout, "Logout", color: Colors.redAccent),
            ],
          ),
        ),
      ),
    );
  }

  Widget drawerItem(IconData icon, String title, {Color color = Colors.white}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color, fontSize: 16)),
      onTap: () {},
    );
  }
}
