import 'package:hive/hive.dart';
part 'attendance.g.dart';

@HiveType(typeId: 1)
class Attendance extends HiveObject{
  @HiveField(0)
  int studentKey;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  bool isPresent;

  Attendance({
    required this.studentKey,
    required this.date, 
    required this.isPresent,
  });
}