import '../../data/repositories/student_repo.dart';
import '../../domain/models/student.dart';

class StudentService {
  final StudentRepository _studentRepo;

  StudentService(this._studentRepo);

  //Add a new student (with validation & duplicate check)
  Future<int> addStudent(Student student) async {
    // Basic validation
    if (student.fullName.trim().isEmpty) {
      throw Exception('Student name cannot be empty.');
    }

    if (student.school.trim().isEmpty) {
      throw Exception('School must be specified.');
    }

    // Duplicate check (same name + school + grade)
    final existing = _studentRepo.getAllStudents().where((s) =>
      s.fullName.toLowerCase() == student.fullName.toLowerCase() &&
      s.school.toLowerCase() == student.school.toLowerCase() &&
      s.grade.toLowerCase() == student.grade.toLowerCase()
    );

    if (existing.isNotEmpty) {
      throw Exception('Student already exists in this grade and school.');
    }

    // Save to Hive via repo
    return await _studentRepo.addStudent(student);
  }

  //Update student info
  Future<void> updateStudent(Student student) async {
    if (student.fullName.trim().isEmpty) {
      throw Exception('Student name cannot be empty.');
    }
    await _studentRepo.updateStudent(student);
  }

  //Delete student (and optionally attendance cleanup later)
  Future<void> deleteStudent(int key) async {
    final student = _studentRepo.getByKey(key);
    if (student == null) throw Exception('Student not found.');
    await _studentRepo.deleteStudent(key);
  }

  //Get all students
  List<Student> getAllStudents() {
    return _studentRepo.getAllStudents();
  }

  //Search students with optional filters
  List<Student> searchStudents({
    String? name,
    String? school,
    String? grade,
    String? gender,
  }) {
    return _studentRepo.searchStudents(
      name: name,
      school: school,
      grade: grade,
      gender: gender,
    );
  }

  //Get single student by Hive key
  Student? getStudentByKey(int key) {
    return _studentRepo.getByKey(key);
  }
}
