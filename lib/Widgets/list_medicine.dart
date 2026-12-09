import 'package:flutter/material.dart';

class MedicineListCard extends StatelessWidget {
  final String medicineName;
  final String dosage;
  final String date;
  final String time;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const MedicineListCard({
    super.key,
    required this.medicineName,
    required this.dosage,
    required this.date,
    required this.time,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 10,
            spreadRadius: 2,
            offset: Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 65,
                width: 65,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(0xFFE6F7F4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset('assets/images/medicinelogo.png'),
              ),

              SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medicineName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFE6F7F4),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        dosage,
                        style: TextStyle(
                          color: Color(0xFF03BFA8),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: onEdit,
                icon: Icon(Icons.edit_outlined, color: Color(0xFF03BFA8)),
              ),

              IconButton(
                onPressed: onDelete,
                icon: Icon(Icons.delete_outline, color: Colors.redAccent),
              ),
            ],
          ),

          SizedBox(height: 15),
          Divider(height: 1),
          SizedBox(height: 12),

          Row(
            children: [
              Icon(Icons.calendar_month_outlined, size: 17, color: Colors.grey),

              SizedBox(width: 6),

              Text(date, style: TextStyle(fontSize: 12, color: Colors.grey)),

              Spacer(),

              Icon(Icons.access_time, size: 17, color: Colors.grey),

              SizedBox(width: 6),

              Text(time, style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}
