import 'package:hive/hive.dart';

@HiveType(typeId: 1)
class MedicineModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String userid;
  @HiveField(2)
  final String medicineName;
  @HiveField(3)
  final String dosage;
  @HiveField(4)
  final DateTime startDate;
  @HiveField(5)
  final DateTime endTime;
  @HiveField(6)
  final int hour;
  @HiveField(7)
  final int minute;
  @HiveField(8)
  String status;

  MedicineModel({
    required this.id,
    required this.userid,
    required this.medicineName,
    required this.dosage,
    required this.startDate,
    required this.endTime,
    required this.hour,
    required this.minute,
    required this.status,
  });
}
