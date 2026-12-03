import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomDateField extends StatelessWidget {
  final String hintText;
  final DateTime? selectedDate;
  final VoidCallback onTap;

  const CustomDateField({
    super.key,
    required this.hintText,
    required this.selectedDate,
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
          selectedDate == null
              ? hintText
              : DateFormat('dd MMM yyyy').format(selectedDate!),
        ),
        leading: Icon(Icons.calendar_month),
        trailing: Icon(Icons.arrow_forward_ios_outlined),
        onTap: onTap,
      ),
    );
  }
}
