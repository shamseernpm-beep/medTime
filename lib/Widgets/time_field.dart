import 'package:flutter/material.dart';

class CustomTimeField extends StatelessWidget {
  final TimeOfDay? selectedTime;
  final VoidCallback onTap;

  const CustomTimeField({
    super.key,
    required this.selectedTime,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Color(0xFFD6E2D7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        title: Text(
          selectedTime == null ? "Select Time" : selectedTime!.format(context),
        ),
        leading: Icon(Icons.access_time),
        trailing: Icon(Icons.arrow_forward_ios_outlined),
        onTap: onTap,
      ),
    );
  }
}
