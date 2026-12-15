import 'package:hive/hive.dart';

part 'medicine_model.g.dart';

@HiveType(typeId: 1)
class MedicineModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String userId;
  @HiveField(2)
  final String medicineName;
  @HiveField(3)
  final String dosage;
  @HiveField(4)
  final DateTime startDate;
  @HiveField(5)
  final DateTime endDate;
  @HiveField(6)
  final int hour;
  @HiveField(7)
  final int minute;
  @HiveField(8)
  String status;

  MedicineModel({
    required this.id,
    required this.userId,
    required this.medicineName,
    required this.dosage,
    required this.startDate,
    required this.endDate,
    required this.hour,
    required this.minute,
    required this.status,
  });
}
