import '../../data/repositories/attendance_repo.dart';
import '../../data/repositories/student_repo.dart';
import '../../domain/models/attendance.dart';

class AttendanceService {
  final AttendanceRepo _attendanceRepo;
  final StudentRepository _studentRepo;

  AttendanceService(this._attendanceRepo, this._studentRepo);

  //Mark attendance for a student (present/absent)
  Future<int?> markAttendance({
    required int studentKey,
    required bool isPresent,
  }) async {
  
    final student = _studentRepo.getByKey(studentKey);
    if (student == null) {
      throw Exception('Student not found.');
    }

 
    if (_attendanceRepo.hasAttendanceForToday(studentKey)) {
      throw Exception('Attendance already marked for this student today.');
    }

    final attendance = Attendance(
      studentKey: studentKey,
      date: DateTime.now(),
      isPresent: isPresent,
    );

    return await _attendanceRepo.markAttendance(attendance);
  }

  //Update existing attendance (e.g., from absent → present)
  Future<void> updateAttendance(Attendance attendance) async {
    await _attendanceRepo.updateAttendance(attendance);
  }

  //Delete attendance record
  Future<void> deleteAttendance(int key) async {
    await _attendanceRepo.deleteAttendance(key);
  }

  //Get all attendance for a given date
  List<Attendance> getAttendanceByDate(DateTime date) {
    return _attendanceRepo.getAttendanceByDate(date);
  }

  //Get all attendance records for a specific student
  List<Attendance> getAttendanceByStudent(int studentKey) {
    return _attendanceRepo.getAttendanceByStudent(studentKey);
  }

  //Get all attendance entries (useful for summaries/reports)
  List<Attendance> getAllAttendance() {
    return _attendanceRepo.getAllAttendance();
  }

  //Calculate attendance percentage for a student
  double getAttendancePercentage(int studentKey) {
    final records = _attendanceRepo.getAttendanceByStudent(studentKey);
    if (records.isEmpty) return 0.0;

    final presentCount = records.where((a) => a.isPresent).length;
    return (presentCount / records.length) * 100;
  }
}
