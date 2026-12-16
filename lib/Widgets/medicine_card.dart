import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';

class MedicineCard extends StatelessWidget {
  final String medicineName;
  final String dosage;
  final String time;
  final VoidCallback onTaken;
  final VoidCallback onSkipped;
  final VoidCallback onPressed;

  const MedicineCard({
    super.key,
    required this.medicineName,
    required this.dosage,
    required this.time,
    required this.onTaken,
    required this.onSkipped,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.grey,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.main),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Image.asset(
                  'assets/images/medicinelogo.png',
                  width: 75,
                  height: 75,
                  fit: BoxFit.contain,
                ),

                SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(medicineName),
                      SizedBox(height: 5),
                      Text(dosage),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 18,
                            color: AppColors.main,
                          ),
                          SizedBox(width: 5),
                          Text(time),
                        ],
                      ),
                    ],
                  ),
                ),

                PopupMenuButton(
                  icon: Icon(Icons.more_vert, color: AppColors.main),
                  itemBuilder: (context) => [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Delete')),
                    PopupMenuItem(
                      value: 'details',
                      child: Text('View Details'),
                    ),
                  ],
                  onSelected: (value) {
                    if (value == 'edit') {
                      print('Edit clicked');
                    } else if (value == 'delete') {
                      print('Delete clicked');
                    } else if (value == 'details') {
                      print('Details clicked');
                    }
                  },
                ),
              ],
            ),

            SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onTaken,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.main,
                      foregroundColor: Colors.white,
                    ),
                    child: Text("Taken"),
                  ),
                ),
                SizedBox(width: 12),

                Expanded(
                  child: OutlinedButton(
                    onPressed: onSkipped,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.main,
                      side: BorderSide(color: AppColors.main),
                    ),
                    child: Text("Skipped"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
