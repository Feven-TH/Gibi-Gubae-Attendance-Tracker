import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/models/attendance.dart';
import '../../domain/models/student.dart';
import '../../domain/models/summary.dart';

class HiveConfig {
  static Future<void> init() async{
    await Hive.initFlutter();
    
    Hive.registerAdapter(StudentAdapter());
    Hive.registerAdapter(AttendanceAdapter());
    Hive.registerAdapter(SummaryAdapter());

    await Hive.openBox<Student>('students');
    await Hive.openBox<Attendance>('attendance');
    await Hive.openBox<Summary>('summaries');    
    }
  }

