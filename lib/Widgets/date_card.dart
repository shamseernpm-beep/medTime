import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';

class DateCard extends StatelessWidget {
  final String date;

  const DateCard({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),

        decoration: BoxDecoration(
          color: AppColors.grey,
          borderRadius: BorderRadius.circular(8),
        ),

        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.calendar_month_outlined,
              color: AppColors.main,
              size: 20,
            ),

            SizedBox(width: 10),

            Text(
              date,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
