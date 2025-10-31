import 'package:flutter/material.dart';
import 'package:t_ride/theme/app_colors.dart';


class PromoCard extends StatelessWidget {
  const PromoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Enjoy stress-free travel\nwith Uber Reserve",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                SizedBox(height: 8),
                Text("Book in advance",
                    style: TextStyle(color: AppColors.darkText)),
              ],
            ),
          ),
          Image.asset('assets/car.png', height: 50)
        ],
      ),
    );
  }
}
