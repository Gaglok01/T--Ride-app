import 'package:flutter/material.dart';
import 'package:t_ride/Theme/app_colors.dart';


class TabButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;

  const TabButton({
    super.key,
    required this.icon,
    required this.label,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon,
            color: selected ? AppColors.darkText : Colors.black54, size: 24),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
                color: selected ? AppColors.darkText : Colors.black54,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }
}
