import 'package:hive/hive.dart';
part 'student.g.dart';

@HiveType(typeId: 0)
class Student extends HiveObject {
  @HiveField(0)
  String fullName;
  
  @HiveField(1)
  String gender;

  @HiveField(2)
  String school;

  @HiveField(3)
  String grade;

  @HiveField(4)
  String? phoneNumber;

  @HiveField(5)
  String? parentName;

  @HiveField(6)
  String? parentContact;

  Student({
    required this.fullName,
    required this.gender,
    required this.school,
    required this.grade,
    this.phoneNumber,
    this.parentName,
    this.parentContact,
  });
}