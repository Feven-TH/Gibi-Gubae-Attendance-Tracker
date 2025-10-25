// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SummaryAdapter extends TypeAdapter<Summary> {
  @override
  final int typeId = 2;

  @override
  Summary read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Summary(
      date: fields[0] as DateTime,
      totalPresent: fields[1] as int,
      totalAbsent: fields[2] as int,
      attendanceBySchool: (fields[3] as Map).cast<String, int>(),
      malePresent: fields[4] as int,
      femalePresent: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Summary obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.totalPresent)
      ..writeByte(2)
      ..write(obj.totalAbsent)
      ..writeByte(3)
      ..write(obj.attendanceBySchool)
      ..writeByte(4)
      ..write(obj.malePresent)
      ..writeByte(5)
      ..write(obj.femalePresent);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SummaryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
