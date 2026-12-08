import 'package:flutter/material.dart';
import 'package:med_time/routes/navigator.dart';
import 'package:med_time/Widgets/list_medicine.dart';

class Medicines extends StatefulWidget {
  const Medicines({super.key});

  @override
  State<Medicines> createState() => _MedicineListState();
}

class _MedicineListState extends State<Medicines> {
  final List<Map<String, String>> medicines = [
    {
      "name": "Paracetamol",
      "dosage": "1 Tab",
      "date": "03 Dec 2026",
      "time": "09:00 AM",
    },
    {
      "name": "Vitamin C",
      "dosage": "2 Tab",
      "date": "03 Dec 2026",
      "time": "01:00 PM",
    },
    {
      "name": "Calcium Tablet",
      "dosage": "1 Tab",
      "date": "04 Dec 2026",
      "time": "08:00 AM",
    },
    {
      "name": "cirum",
      "dosage": "2 Tab",
      "date": "25 Dec 2026",
      "time": "6:00 PM",
    },
  ];

  Future<void> click() async {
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
              onPressed: () {
                Navigator.pop(context);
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
                "Medicine List",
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
                          return MedicineListCard(
                            medicineName: medicine["name"]!,
                            dosage: medicine["dosage"]!,
                            date: medicine["date"]!,
                            time: medicine["time"]!,
                            onEdit: () {
                              MovePage.gotoAddpage(context);
                            },
                            onDelete: () {
                              click();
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
