import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';

class DateCard extends StatelessWidget {
  final String date;

  const DateCard({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.grey,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.main),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.calendar_month_outlined,
              color: AppColors.main,
              size: 22,
            ),
            SizedBox(width: 12),
            Text(
              date,
              style: TextStyle(
                fontSize: 16,
                color: AppColors.main,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
