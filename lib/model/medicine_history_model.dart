import 'package:hive/hive.dart';

part 'medicine_history_model.g.dart';

@HiveType(typeId: 2)
class MedicineHistoryModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String medicineId;
  @HiveField(2)
  final String userId;
  @HiveField(3)
  final String medicineName;
  @HiveField(4)
  final String dosage;
  @HiveField(5)
  final DateTime date;
  @HiveField(6)
  final String status;

  MedicineHistoryModel({
    required this.id,
    required this.medicineId,
    required this.userId,
    required this.medicineName,
    required this.dosage,
    required this.date,
    required this.status,
  });
}
