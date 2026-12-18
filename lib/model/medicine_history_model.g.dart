// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medicine_history_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MedicineHistoryModelAdapter extends TypeAdapter<MedicineHistoryModel> {
  @override
  final int typeId = 2;

  @override
  MedicineHistoryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MedicineHistoryModel(
      id: fields[0] as String,
      medicineId: fields[1] as String,
      userId: fields[2] as String,
      medicineName: fields[3] as String,
      dosage: fields[4] as String,
      date: fields[5] as DateTime,
      status: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MedicineHistoryModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.medicineId)
      ..writeByte(2)
      ..write(obj.userId)
      ..writeByte(3)
      ..write(obj.medicineName)
      ..writeByte(4)
      ..write(obj.dosage)
      ..writeByte(5)
      ..write(obj.date)
      ..writeByte(6)
      ..write(obj.status);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MedicineHistoryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
