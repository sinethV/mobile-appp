import 'package:classroomkindred/backend/supabase_student_api.dart';
import 'package:classroomkindred/backend/supabase_database_seeder.dart';
import 'package:classroomkindred/models/student.dart';

class StudentService {
  final SupabaseStudentApi _api = SupabaseStudentApi();

  Future<List<Student>> getAllStudents() async {
    try {
      return await _api.getAll();
    } catch (e) {
      throw Exception('Failed to fetch students: $e');
    }
  }

  Future<Student?> getStudentById(String id) async {
    try {
      return await _api.getById(id);
    } catch (e) {
      throw Exception('Failed to fetch student: $e');
    }
  }

  Future<Student> createStudent(Student student) async {
    try {
      final id = await _api.insert(student);
      final createdStudent = await _api.getById(id);
      return createdStudent ?? student.copyWith(id: id);
    } catch (e) {
      throw Exception('Failed to create student: $e');
    }
  }

  Future<Student> updateStudent(String id, Student student) async {
    try {
      await _api.update(id, student);
      final updatedStudent = await _api.getById(id);
      return updatedStudent ?? student;
    } catch (e) {
      throw Exception('Failed to update student: $e');
    }
  }

  Future<bool> deleteStudent(String id) async {
    try {
      await _api.delete(id);
      return true;
    } catch (e) {
      throw Exception('Failed to delete student: $e');
    }
  }

  Future<List<Student>> searchStudents(String query) async {
    try {
      return await _api.searchStudents(query);
    } catch (e) {
      throw Exception('Failed to search students: $e');
    }
  }

  Future<List<Student>> getStudentsByGender(String gender) async {
    try {
      return await _api.getStudentsByGender(gender);
    } catch (e) {
      throw Exception('Failed to fetch students by gender: $e');
    }
  }

  Future<Map<String, dynamic>> getStudentStatistics() async {
    try {
      final students = await getAllStudents();
      final maleCount = students.where((s) => s.gender.toLowerCase() == 'male').length;
      final femaleCount = students.where((s) => s.gender.toLowerCase() == 'female').length;
      
      return {
        'total': students.length,
        'male': maleCount,
        'female': femaleCount,
      };
    } catch (e) {
      throw Exception('Failed to get statistics: $e');
    }
  }

  // Database management methods
  Future<void> seedDatabase({int count = 20}) async {
    try {
      await SupabaseDatabaseSeeder.seedStudents(count: count);
    } catch (e) {
      throw Exception('Failed to seed database: $e');
    }
  }

  Future<void> clearDatabase() async {
    try {
      await SupabaseDatabaseSeeder.clearAllStudents();
    } catch (e) {
      throw Exception('Failed to clear database: $e');
    }
  }

  Future<void> reseedDatabase({int count = 20}) async {
    try {
      await SupabaseDatabaseSeeder.reseedDatabase(count: count);
    } catch (e) {
      throw Exception('Failed to reseed database: $e');
    }
  }

  Future<int> getStudentsCount() async {
    try {
      return await _api.getStudentsCount();
    } catch (e) {
      throw Exception('Failed to count students: $e');
    }
  }
}