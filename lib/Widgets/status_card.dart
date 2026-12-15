import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  final IconData icon;
  final int count;
  final String title;
  final Color color;
  final Color backgroundColor;

  const StatusCard({
    super.key,
    required this.icon,
    required this.count,
    required this.title,
    required this.color,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 25),
          SizedBox(height: 8),
          Text(
            "$count",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(title, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
