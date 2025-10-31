import 'package:flutter/material.dart';
import 'package:t_ride/Theme/app_colors.dart';
import 'package:t_ride/widgets/promo_card.dart';


class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> options = [
      {"icon": Icons.payment, "label": "Payments"},
      {"icon": Icons.history, "label": "Ride History"},
      {"icon": Icons.notifications, "label": "Notifications"},
      {"icon": Icons.settings, "label": "Settings"},
      {"icon": Icons.help_outline, "label": "Support"},
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/user.png'),
                  radius: 30,
                ),
                SizedBox(width: 12),
                Text("Hi, Koffivi",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 24),
            const Text("Account Settings",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            ...options.map((item) {
              return ListTile(
                leading: Icon(item["icon"], color: AppColors.darkText),
                title: Text(item["label"]),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              );
            }).toList(),
            const SizedBox(height: 24),
            const Text("Promo",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            const PromoCard(),
          ],
        ),
      ),
    );
  }
}
