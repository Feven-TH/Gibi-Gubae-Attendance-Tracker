import 'package:flutter/material.dart';
import '../domain/models/attendance.dart';
import '../services/attendance_service.dart';

class AttendanceProvider extends ChangeNotifier {
  final AttendanceService _attendanceService;

  List<Attendance> _attendanceRecords = [];
  List<Attendance> get attendanceRecords => _attendanceRecords;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AttendanceProvider(this._attendanceService);

  // Load all attendance (optional: or by date)
  Future<void> loadAllAttendance() async {
    _isLoading = true;
    notifyListeners();

    _attendanceRecords = _attendanceService.getAllAttendance();

    _isLoading = false;
    notifyListeners();
  }

  // Load attendance for a specific date
  Future<void> loadAttendanceByDate(DateTime date) async {
    _isLoading = true;
    notifyListeners();

    _attendanceRecords = _attendanceService.getAttendanceByDate(date);

    _isLoading = false;
    notifyListeners();
  }

  // Mark attendance for a student
  Future<void> markAttendance(int studentKey, bool isPresent) async {
  _isLoading = true;
  notifyListeners();

  try {
    await _attendanceService.markAttendance(
      studentKey: studentKey,
      isPresent: isPresent,
    );

    await loadAttendanceByDate(DateTime.now());
  } catch (e) {
    _isLoading = false;
    notifyListeners();
    rethrow;
  }
}


  // Update attendance (e.g., absent -> present)
  Future<void> updateAttendance(Attendance attendance) async {
    await _attendanceService.updateAttendance(attendance);
    await loadAttendanceByDate(attendance.date);
  }

  // Delete attendance
  Future<void> deleteAttendance(int key) async {
    await _attendanceService.deleteAttendance(key);
    await loadAllAttendance();
  }

  // Calculate attendance percentage for a student
  double getAttendancePercentage(int studentKey) {
    return _attendanceService.getAttendancePercentage(studentKey);
  }
}
