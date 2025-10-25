import 'package:hive/hive.dart';
import '../../domain/models/attendance.dart';

class AttendanceRepo {
  final Box<Attendance> _attendanceBox = Hive.box<Attendance>('attendance');

  Future<int?> markAttendance(Attendance attendance) async {
    final id = await _attendanceBox.add(attendance);
    await attendance.save(); 
    return id;
  }

  //Updates an existing attendance record
  Future<void> updateAttendance(Attendance attendance) async {
    await attendance.save();
  }

  //Deletes attendance record 
  Future<void> deleteAttendance(int key) async {
    await _attendanceBox.delete(key);
  }

  //Returns all attendance records-- for export stuff
  List<Attendance> getAllAttendance() {
    return _attendanceBox.values.toList();
  }

  //Returns all attendance records for a specific student
  List<Attendance> getAttendanceByStudent(int studentKey) {
    return _attendanceBox.values
        .where((a) => a.studentKey == studentKey)
        .toList();
  }

  //Returns all attendance records for a specific date
  List<Attendance> getAttendanceByDate(DateTime date) {
    return _attendanceBox.values
        .where((a) =>
            a.date.year == date.year &&
            a.date.month == date.month &&
            a.date.day == date.day)
        .toList();
  }

  //Check if a student has already been marked today
  bool hasAttendanceForToday(int studentKey) {
    final today = DateTime.now();
    return _attendanceBox.values.any((a) =>
        a.studentKey == studentKey &&
        a.date.year == today.year &&
        a.date.month == today.month &&
        a.date.day == today.day);
  }
}
