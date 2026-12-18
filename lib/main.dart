import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:med_time/model/medicine_history_model.dart';
import 'package:med_time/model/medicine_model.dart';
import 'package:med_time/model/user_model.dart';
import 'package:med_time/screens/splash.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(MedicineModelAdapter());
  Hive.registerAdapter(MedicineHistoryModelAdapter());

  await Hive.openBox<UserModel>("users");
  await Hive.openBox<MedicineModel>("medicines");
  await Hive.openBox<MedicineHistoryModel>("history");

  runApp(MedTime());
}

class MedTime extends StatelessWidget {
  const MedTime({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Splash());
  }
}
