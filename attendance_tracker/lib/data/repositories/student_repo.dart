import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/models/student.dart';

class StudentRepository {
  final Box<Student> _studentBox = Hive.box<Student>('students');
  
  // add student
  Future<int> addStudent(Student student) async {
    final id = await _studentBox.add(student);
    await student.save();
    return id;
  }

  // Update existing student
  Future<void> updateStudent(Student student) async {
    await student.save();
  }

  // Delete student by key
  Future<void> deleteStudent(int key) async {
    await _studentBox.delete(key);
  }

  // Fetch a single student by Hive key
  Student? getByKey(int key) {
    return _studentBox.get(key);
  }

  // Get all students
  List<Student> getAllStudents() {
    return _studentBox.values.toList();
  }

  // Search / filter students
  List<Student> searchStudents({
    String? name,
    String? school,
    String? grade,
    String? gender,
  }) {
    var students = _studentBox.values.toList();

    return students.where((s) {
      if (name != null && !s.fullName.toLowerCase().contains(name.toLowerCase())) {
        return false;
      }
      if (school != null && s.school != school) return false;
      if (grade != null && s.grade != grade) return false;
      if (gender != null && s.gender != gender) return false;
      return true;
    }).toList();
  }
}
