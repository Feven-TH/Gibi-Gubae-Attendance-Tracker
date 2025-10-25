import 'package:hive/hive.dart';
part 'summary.g.dart';

@HiveType(typeId:2)
class Summary extends HiveObject{
  @HiveField(0)
  DateTime date;

  @HiveField(1)
  int totalPresent;

  @HiveField(2)
  int totalAbsent;

  @HiveField(3)
  Map<String, int> attendanceBySchool;

  @HiveField(4)
  int malePresent;

  @HiveField(5)
  int femalePresent;

  Summary({
    required this.date,
    required this.totalPresent,
    required this.totalAbsent,
    required this.attendanceBySchool,
    required this.malePresent,
    required this.femalePresent,
  });
}

