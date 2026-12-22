import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:med_time/color/color.dart';
import 'package:med_time/model/medicine_model.dart';
import 'package:med_time/service/medicine_service.dart';

class Details extends StatefulWidget {
  final MedicineModel medicine;

  const Details({super.key, required this.medicine});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  final MedicineService medicineService = MedicineService();

  void deleteMedicine() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Delete Medicine?"),
          content: const Text("Are you sure you want to delete this medicine?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                await medicineService.deleteMedicine(widget.medicine.id);

                if (!dialogContext.mounted || !mounted) return;

                Navigator.pop(dialogContext);
                Navigator.pop(context, true);
              },
              child: const Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final medicine = widget.medicine;

    final doseTime = DateTime(2000, 1, 1, medicine.hour, medicine.minute);

    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/background.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back_ios),
                ),
                const SizedBox(height: 25),
                Center(
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor: AppColors.main,
                    child: Image.asset(
                      "assets/images/medicinelogo.png",
                      width: 80,
                      height: 80,
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                Center(
                  child: Text(
                    medicine.medicineName,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Center(
                  child: Text(
                    medicine.dosage,
                    style: TextStyle(
                      fontSize: 19,
                      color: AppColors.main,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 35),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppColors.grey,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.main),
                  ),
                  child: Column(
                    children: [
                      detailRow(
                        Icons.calendar_month_outlined,
                        "Start: ${DateFormat('MMM d, yyyy').format(medicine.startDate)}",
                      ),
                      const SizedBox(height: 20),
                      detailRow(
                        Icons.event_available,
                        "End: ${DateFormat('MMM d, yyyy').format(medicine.endDate)}",
                      ),
                      const SizedBox(height: 20),
                      detailRow(
                        Icons.access_time,
                        DateFormat('h:mm a').format(doseTime),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: deleteMedicine,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    icon: const Icon(Icons.delete_outline),
                    label: const Text("Delete Medicine"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget detailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppColors.main),
        const SizedBox(width: 15),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: AppColors.main,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
