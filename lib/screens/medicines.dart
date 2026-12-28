import 'package:flutter/material.dart';
import 'package:med_time/routes/navigator.dart';
import 'package:med_time/Widgets/list_medicine.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:med_time/service/medicine_service.dart';
import 'package:med_time/model/medicine_model.dart';
import 'package:intl/intl.dart';

class Medicines extends StatefulWidget {
  const Medicines({super.key});

  @override
  State<Medicines> createState() => _MedicineListState();
}

class _MedicineListState extends State<Medicines> {
  final MedicineService medicineService = MedicineService();
  List<MedicineModel> medicines = [];

  String? currentUserId;

  Future<void> loadMedicines() async {
    final user = await SharedPreferences.getInstance();

    currentUserId = user.getString("currentUserId");

    final allMedicines = medicineService.getMedicines();

    setState(() {
      medicines = allMedicines
          .where((medicine) => medicine.userId == currentUserId)
          .toList();
    });
  }

  @override
  void initState() {
    super.initState();
    loadMedicines();
  }

  Future<void> click(String medicineId) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Medicine?"),
          content: Text("Are you sure you want to delete this medicine?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                await medicineService.deleteMedicine(medicineId);

                Navigator.pop(context);
                await loadMedicines();
              },
              child: Text("Delete", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background.png"),
            fit: BoxFit.cover,
          ),
        ),

        child: Column(
          children: [
            AppBar(
              title: Text(
                "Medicine List ",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Color(0xFF03BFA8),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "My Medicines",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Manage your daily medicines",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Text(
                                  "${medicines.length} Medicines Added",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.medication, color: Colors.white, size: 65),
                        ],
                      ),
                    ),

                    SizedBox(height: 25),

                    Text(
                      "All Medicines",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    Expanded(
                      child: ListView.builder(
                        itemCount: medicines.length,
                        itemBuilder: (context, index) {
                          final medicine = medicines[index];

                          String date = DateFormat('dd MMM yyyy')
                              .format(medicine.startDate);

                          String time = DateFormat('hh:mm a').format(
                            DateTime(
                              2026,
                              1,
                              1,
                              medicine.hour,
                              medicine.minute,
                            ),
                          );

                          return MedicineListCard(
                            medicineName: medicine.medicineName,
                            dosage: medicine.dosage,
                            date: date,
                            time: time,

                            onEdit: () async {
                              await MovePage.gotoAddpage(
                                context,
                                medicine: medicine,
                              );

                              if (!mounted) return;

                              loadMedicines();
                            },
                            onDelete: () {
                              click(medicine.id);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
