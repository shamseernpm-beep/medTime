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

  Future<void> deleteMedicine(String id) async {
    for (var key in medicineBox.keys) {
      final medicine = medicineBox.get(key);

      if (medicine?.id == id) {
        await medicineBox.delete(key);
        break;
      }
    }
  }
}
