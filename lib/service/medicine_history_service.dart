import 'package:hive/hive.dart';
import 'package:med_time/model/medicine_history_model.dart';

class MedicineHistoryService {
  final Box<MedicineHistoryModel> historyBox = Hive.box<MedicineHistoryModel>(
    'history',
  );

  Future<void> addHistory(MedicineHistoryModel history) async {
    await historyBox.add(history);
  }

  List<MedicineHistoryModel> getHistory() {
    return historyBox.values.toList();
  }

  List<MedicineHistoryModel> getUserHistory(String userId) {
    return historyBox.values
        .where((history) => history.userId == userId)
        .toList();
  }

  Future<void> deleteHistory(MedicineHistoryModel history) async {
    await history.delete();
  }
}
