import 'package:hive_flutter/hive_flutter.dart';
import 'package:med_time/model/medicine_model.dart';

class MedicineService {
  final Box<MedicineModel> medicineBox = Hive.box<MedicineModel>("medicines");

  Future<void> addMedicine(MedicineModel medicine) async {
    await medicineBox.add(medicine);
  }

  List<MedicineModel> getMedicines() {
    return medicineBox.values.toList();
  }

  Future<void> deleteMedicine(int index) async {
    await medicineBox.deleteAt(index);
  }
}
