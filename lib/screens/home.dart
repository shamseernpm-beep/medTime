import 'dart:async';

import 'package:flutter/material.dart';
import 'package:med_time/color/color.dart';
import 'package:intl/intl.dart';
import 'package:med_time/routes/navigator.dart';
import 'package:med_time/widgets/date_card.dart';
import 'package:med_time/Widgets/medicine_card.dart';
import 'package:med_time/Widgets/elevatedbutton.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:med_time/model/user_model.dart';
import 'package:med_time/service/user_service.dart';
import 'package:med_time/model/medicine_model.dart';
import 'package:med_time/service/medicine_service.dart';
import 'package:med_time/model/medicine_history_model.dart';
import 'package:med_time/service/medicine_history_service.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final MedicineService medicineService = MedicineService();
  final MedicineHistoryService historyService = MedicineHistoryService();
  final UserService service = UserService();

  String userName = "";
  String? currentUserId;

  MedicineModel? nextMedicine;
  DateTime? nextDoseDateTime;

  Timer? homeTimer;
  bool checkingDoses = false;
  bool savingDose = false;

  @override
  void initState() {
    super.initState();
    getUserName();
    checkDoses();

    homeTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      checkDoses();
    });
  }

  @override
  void dispose() {
    homeTimer?.cancel();
    super.dispose();
  }

  Future<void> checkDoses() async {
    if (!mounted || checkingDoses || savingDose) return;

    checkingDoses = true;

    await markMissedDoses();

    if (mounted) {
      await loadUpcomingMedicine();
    }

    checkingDoses = false;
  }

  Future<void> getUserName() async {
    final user = await SharedPreferences.getInstance();
    final userId = user.getString("currentUserId");

    if (userId == null) return;

    final users = service.getUser();
    UserModel? currentUser;

    for (var user in users) {
      if (user.id == userId) {
        currentUser = user;
        break;
      }
    }

    if (!mounted) return;

    if (currentUser != null) {
      setState(() {
        userName = currentUser!.name;
      });
    }
  }

  Future<void> loadUpcomingMedicine() async {
    final user = await SharedPreferences.getInstance();

    currentUserId = user.getString("currentUserId");

    if (currentUserId == null || !mounted) return;

    final allMedicines = medicineService.getMedicines();

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    MedicineModel? upcoming;
    DateTime? upcomingTime;

    for (var medicine in allMedicines) {
      if (medicine.userId != currentUserId) {
        continue;
      }

      final start = DateTime(
        medicine.startDate.year,
        medicine.startDate.month,
        medicine.startDate.day,
      );

      final end = DateTime(
        medicine.endDate.year,
        medicine.endDate.month,
        medicine.endDate.day,
      );

      DateTime candidate;

      if (today.isBefore(start)) {
        candidate = DateTime(
          start.year,
          start.month,
          start.day,
          medicine.hour,
          medicine.minute,
        );
      } else if (!today.isAfter(end)) {
        final todayDose = DateTime(
          now.year,
          now.month,
          now.day,
          medicine.hour,
          medicine.minute,
        );

        if (todayDose.isAfter(now)) {
          candidate = todayDose;
        } else {
          candidate = DateTime(
            now.year,
            now.month,
            now.day + 1,
            medicine.hour,
            medicine.minute,
          );
        }
      } else {
        continue;
      }

      final alreadyRecorded = historyService
          .getUserHistory(currentUserId!)
          .any(
            (entry) =>
                entry.medicineId == medicine.id &&
                entry.date.year == candidate.year &&
                entry.date.month == candidate.month &&
                entry.date.day == candidate.day &&
                (entry.status == "Taken" ||
                    entry.status == "Skipped" ||
                    entry.status == "Missed"),
          );

      if (alreadyRecorded) {
        continue;
      }

      final candidateDay = DateTime(
        candidate.year,
        candidate.month,
        candidate.day,
      );

      if (candidate.isAfter(now) &&
          !candidateDay.isAfter(end) &&
          (upcomingTime == null || candidate.isBefore(upcomingTime))) {
        upcoming = medicine;
        upcomingTime = candidate;
      }
    }

    if (!mounted) return;

    setState(() {
      nextMedicine = upcoming;
      nextDoseDateTime = upcomingTime;
    });
  }

  Future<void> saveMedicineHistory(String status) async {
    if (nextMedicine == null ||
        nextDoseDateTime == null ||
        currentUserId == null ||
        savingDose ||
        checkingDoses) {
      return;
    }

    savingDose = true;

    final medicine = nextMedicine!;
    final doseTime = nextDoseDateTime!;
    final userId = currentUserId!;

    final alreadyRecorded = historyService
        .getUserHistory(userId)
        .any(
          (entry) =>
              entry.medicineId == medicine.id &&
              entry.date.year == doseTime.year &&
              entry.date.month == doseTime.month &&
              entry.date.day == doseTime.day,
        );

    if (!alreadyRecorded) {
      final history = MedicineHistoryModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        medicineId: medicine.id,
        userId: userId,
        medicineName: medicine.medicineName,
        dosage: medicine.dosage,
        date: doseTime,
        status: doseTime.isAfter(DateTime.now()) ? status : "Missed",
      );

      await historyService.addHistory(history);
    }

    savingDose = false;

    if (mounted) {
      await loadUpcomingMedicine();
    }
  }

  Future<void> markMissedDoses() async {
    final user = await SharedPreferences.getInstance();
    final userId = user.getString("currentUserId");

    if (userId == null || !mounted) return;

    final now = DateTime.now();
    final medicines = medicineService.getMedicines();
    final history = historyService.getUserHistory(userId);

    for (final medicine in medicines) {
      if (!mounted) return;
      if (medicine.userId != userId) continue;

      final end = DateTime(
        medicine.endDate.year,
        medicine.endDate.month,
        medicine.endDate.day,
      );

      var day = DateTime(
        medicine.startDate.year,
        medicine.startDate.month,
        medicine.startDate.day,
      );

      for (
        ;
        !day.isAfter(end);
        day = DateTime(day.year, day.month, day.day + 1)
      ) {
        final dose = DateTime(
          day.year,
          day.month,
          day.day,
          medicine.hour,
          medicine.minute,
        );

        if (!dose.isBefore(now)) break;

        final recorded = history.any(
          (entry) =>
              entry.medicineId == medicine.id &&
              entry.date.year == dose.year &&
              entry.date.month == dose.month &&
              entry.date.day == dose.day,
        );

        if (!recorded) {
          final missed = MedicineHistoryModel(
            id: DateTime.now().microsecondsSinceEpoch.toString(),
            medicineId: medicine.id,
            userId: userId,
            medicineName: medicine.medicineName,
            dosage: medicine.dosage,
            date: dose,
            status: "Missed",
          );

          await historyService.addHistory(missed);
          history.add(missed);
        }
      }
    }
  }

  String getTodayDate() {
    final now = DateTime.now();
    return DateFormat('EEEE, MMMM d, y').format(now);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, top: 40, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hello, $userName!",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 30,
                                color: AppColors.black,
                                height: 1,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Take care of your health",
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                      CircleAvatar(
                        radius: 35,
                        child: Icon(Icons.person, size: 35),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 25),
                DateCard(date: getTodayDate()),
                SizedBox(height: 25),
                Text(
                  "Upcoming Medicines",
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 15),
                nextMedicine == null
                    ? Text(
                        "No upcoming medicines",
                        style: TextStyle(fontSize: 16),
                      )
                    : MedicineCard(
                        medicineName: nextMedicine!.medicineName,
                        dosage: nextMedicine!.dosage,
                        time: DateFormat('hh:mm a').format(nextDoseDateTime!),
                        onTaken: () {
                          saveMedicineHistory('Taken');
                        },
                        onSkipped: () {
                          saveMedicineHistory('Skipped');
                        },
                        onPressed: () {
                          MovePage.gotoDetailspage(
                            context,
                            medicine: nextMedicine!,
                          );
                        },
                      ),
                SizedBox(height: 20),
                CustomButton(
                  buttonText: "+ Add Medicine",
                  onPressed: () async {
                    await MovePage.gotoAddpage(context);
                    await checkDoses();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
