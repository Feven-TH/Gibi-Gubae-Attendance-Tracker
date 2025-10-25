import '../../domain/models/summary.dart';
import '../data/repositories/attendance_repo.dart';
import '../data/repositories/student_repo.dart';
import '../data/repositories/summary_repo.dart';

class SummaryService {
  final AttendanceRepo attendanceRepo;
  final StudentRepository studentRepo;
  final SummaryRepo summaryRepo;

  SummaryService(this.attendanceRepo, this.studentRepo, this.summaryRepo);

  //Generates and stores a summary for the given date
  Future<Summary> generateDailySummary(DateTime date) async {
    final dayAttendance = attendanceRepo.getAttendanceByDate(date);
    final totalPresent = dayAttendance.where((a) => a.isPresent).length;
    final totalAbsent = dayAttendance.length - totalPresent;

    //School-wise aggregation
    final schoolWise = <String, int>{};
    int malePresent = 0;
    int femalePresent = 0;

    for (final att in dayAttendance) {
      final student = studentRepo.getByKey(att.studentKey);
      if (student == null) continue;

      // School count
      schoolWise[student.school] =
          (schoolWise[student.school] ?? 0) + (att.isPresent ? 1 : 0);

      // Gender count
      if (att.isPresent) {
        if (student.gender.toLowerCase() == 'male') malePresent++;
        if (student.gender.toLowerCase() == 'female') femalePresent++;
      }
    }

    // Create the Summary object
    final summary = Summary(
      date: date,
      totalPresent: totalPresent,
      totalAbsent: totalAbsent,
      attendanceBySchool: schoolWise,
      malePresent: malePresent,
      femalePresent: femalePresent,
    );

    // Save using repository
    await summaryRepo.saveSummary(summary);
    return summary;
  }

  // Fetch summary and calculate attendance percentage
  double getAttendancePercentage(Summary summary) {
    final total = summary.totalPresent + summary.totalAbsent;
    if (total == 0) return 0;
    return (summary.totalPresent / total) * 100;
  }
}
