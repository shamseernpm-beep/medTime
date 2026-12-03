import 'package:flutter/material.dart';
import 'package:med_time/navigator/navigator.dart';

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
      backgroundColor: const Color(0xFFF5FAF9),

      appBar: AppBar(
        title: const Text(
          "Medicine List",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF5FAF9),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: const Color(0xFF03BFA8),
                borderRadius: BorderRadius.circular(15),
              ),

              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "My Medicines",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          "Manage your daily medicines",
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          "${medicines.length} Medicines Added",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(Icons.medication, color: Colors.white, size: 65),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Section title
            const Text(
              "All Medicines",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            // Medicine List
            Expanded(
              child: ListView.builder(
                itemCount: medicines.length,

                itemBuilder: (context, index) {
                  final medicine = medicines[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 15),

                    padding: const EdgeInsets.all(15),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 10,
                          spreadRadius: 2,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        Row(
                          children: [
                            // Medicine Image
                            Container(
                              height: 65,
                              width: 65,

                              padding: const EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                color: const Color(0xFFE6F7F4),
                                borderRadius: BorderRadius.circular(12),
                              ),

                              child: Image.asset(
                                'assets/images/medicinelogo.png',
                              ),
                            ),

                            const SizedBox(width: 15),

                            // Medicine Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    medicine["name"]!,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),

                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE6F7F4),
                                      borderRadius: BorderRadius.circular(6),
                                    ),

                                    child: Text(
                                      medicine["dosage"]!,
                                      style: const TextStyle(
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
                              onPressed: () {
                                MovePage.gotoAddpage(context);
                              },
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: Color(0xFF03BFA8),
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                click();
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.redAccent,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        const Divider(height: 1),

                        const SizedBox(height: 12),

                        // Date and Time
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_month_outlined,
                              size: 17,
                              color: Colors.grey,
                            ),

                            const SizedBox(width: 6),

                            Text(
                              medicine["date"]!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),

                            const Spacer(),

                            const Icon(
                              Icons.access_time,
                              size: 17,
                              color: Colors.grey,
                            ),

                            const SizedBox(width: 6),

                            Text(
                              medicine["time"]!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
