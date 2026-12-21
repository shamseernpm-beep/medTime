import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:med_time/Widgets/status_card.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:med_time/model/medicine_history_model.dart';
import 'package:med_time/service/medicine_history_service.dart';
import 'package:intl/intl.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  final MedicineHistoryService historyService = MedicineHistoryService();

  List<MedicineHistoryModel> history = [];
  late final StreamSubscription<BoxEvent> historySubscription;

  Future<void> loadHistory() async {
    final user = await SharedPreferences.getInstance();
    final userId = user.getString("currentUserId");

    if (!mounted) return;

    if (userId == null) {
      setState(() {
        history = [];
      });
      return;
    }

    final userHistory = historyService.getUserHistory(userId);

    // Show the newest entries first.
    userHistory.sort((a, b) => b.date.compareTo(a.date));

    setState(() {
      history = userHistory;
    });
  }

  @override
  void initState() {
    super.initState();

    // Reload when an entry in the history box changes.
    historySubscription = Hive.box<MedicineHistoryModel>('history')
        .watch()
        .listen((event) {
          loadHistory();
        });

    loadHistory();
  }

  @override
  void dispose() {
    historySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int takenCount = history.where((medicine) {
      return medicine.status == "Taken";
    }).length;

    int missedCount = history.where((medicine) {
      return medicine.status == "Missed";
    }).length;

    int skippedCount = history.where((medicine) {
      return medicine.status == "Skipped";
    }).length;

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
                "Medicine History",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
                    Row(
                      children: [
                        Expanded(
                          child: StatusCard(
                            icon: Icons.check_circle_outline,
                            count: takenCount,
                            title: "Taken",
                            color: Colors.green,
                            backgroundColor: Color(0xFFE6F7F4),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: StatusCard(
                            icon: Icons.cancel_outlined,
                            count: missedCount,
                            title: "Missed",
                            color: Colors.red,
                            backgroundColor: Color(0xFFFFEEEE),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: StatusCard(
                            icon: Icons.skip_next,
                            count: skippedCount,
                            title: "Skipped",
                            color: Colors.orange,
                            backgroundColor: Color(0xFFFFF3E0),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    Text(
                      "Recent History",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 15),
                    Expanded(
                      child: ListView.builder(
                        itemCount: history.length,
                        itemBuilder: (context, index) {
                          final medicine = history[index];
                          String status = medicine.status;

                          Color statusColor;
                          Color statusBackground;

                          if (status == "Taken") {
                            statusColor = Colors.green;
                            statusBackground = Color(0xFFE6F7F4);
                          } else if (status == "Missed") {
                            statusColor = Colors.red;
                            statusBackground = Color(0xFFFFEEEE);
                          } else {
                            statusColor = Colors.orange;
                            statusBackground = Color(0xFFFFF3E0);
                          }

                          return Container(
                            margin: EdgeInsets.only(bottom: 15),
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 55,
                                  width: 55,
                                  padding: EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE6F7F4),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Image.asset(
                                    'assets/images/medicinelogo.png',
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        medicine.medicineName,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        "${medicine.dosage}  •  ${DateFormat('dd MMM yyyy').format(medicine.date)}",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        DateFormat('hh:mm a')
                                            .format(medicine.date),
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusBackground,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    status,
                                    style: TextStyle(
                                      color: statusColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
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
            ),
          ],
        ),
      ),
    );
  }
}
