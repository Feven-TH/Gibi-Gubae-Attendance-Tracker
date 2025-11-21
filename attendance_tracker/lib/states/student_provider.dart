import 'package:flutter/material.dart';
import '../domain/models/student.dart';
import '../services/student_service.dart';

class StudentProvider extends ChangeNotifier {
  final StudentService _studentService;


  List<Student> _students = [];
  List<Student> get students => _students;

 
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  StudentProvider(this._studentService) {
    loadStudents();
  }

  Future<void> loadStudents() async {
    _isLoading = true;
    notifyListeners();

    _students = _studentService.getAllStudents();

    _isLoading = false;
    notifyListeners();
  }

// Add a new student
Future<int> addStudent(Student student) async {
  _isLoading = true;
  notifyListeners();

  try {
    final int id = await _studentService.addStudent(student);

    await loadStudents(); 

    _isLoading = false;
    notifyListeners();
    
    return id;
  } catch (e) {
    _isLoading = false;
    notifyListeners();
    rethrow;
  }
}

  // Update a student
  Future<void> updateStudent(Student student) async {
    _isLoading = true;
    notifyListeners();

    await _studentService.updateStudent(student);
    await loadStudents();

    _isLoading = false;
    notifyListeners();
  }

  // Delete a student
  Future<void> deleteStudent(int key) async {
    _isLoading = true;
    notifyListeners();

    await _studentService.deleteStudent(key);
    await loadStudents();

    _isLoading = false;
    notifyListeners();
  }

  // Search / filter students
  void filterStudents({
    String? name,
    String? school,
    String? grade,
    String? gender,
  }) {
    _students = _studentService.searchStudents(
      name: name,
      school: school,
      grade: grade,
      gender: gender,
    );
    notifyListeners();
  }
}
