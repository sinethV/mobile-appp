import 'package:classroomkindred/models/student.dart';
import 'package:classroomkindred/backend/student_api_interface.dart';
import 'package:classroomkindred/supabase/supabase_config.dart';
import 'package:uuid/uuid.dart';

class SupabaseStudentApi implements StudentApi {
  static const String _tableName = 'students';

  @override
  Future<String> insert(Student student) async {
    try {
      final studentData = student.toJson();
      // Generate UUID for new student if not provided
      final uuid = student.id ?? const Uuid().v4();
      studentData['id'] = uuid;
      
      final response = await SupabaseService.insert(_tableName, studentData);
      return response['id'].toString();
    } catch (e) {
      throw Exception('Failed to create student: $e');
    }
  }

  @override
  Future<List<Student>> getAll() async {
    try {
      final response = await SupabaseConfig.client
          .from(_tableName)
          .select()
          .order('latin_name');
      
      return response.map<Student>((json) => Student.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch students: $e');
    }
  }

  @override
  Future<Student?> getById(String id) async {
    try {
      final response = await SupabaseService.getById(_tableName, id);
      return response != null ? Student.fromJson(response) : null;
    } catch (e) {
      throw Exception('Failed to fetch student: $e');
    }
  }

  @override
  Future<void> update(String id, Student student) async {
    try {
      final studentData = student.toJson();
      await SupabaseService.update(_tableName, id, studentData);
    } catch (e) {
      throw Exception('Failed to update student: $e');
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      await SupabaseService.delete(_tableName, id);
    } catch (e) {
      throw Exception('Failed to delete student: $e');
    }
  }

  // Additional Supabase-specific methods
  Future<List<Student>> searchStudents(String query) async {
    try {
      final response = await SupabaseService.searchStudents(query);
      return response.map<Student>((json) => Student.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to search students: $e');
    }
  }

  Future<List<Student>> getStudentsByGender(String gender) async {
    try {
      final response = await SupabaseService.getStudentsByGender(gender);
      return response.map<Student>((json) => Student.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch students by gender: $e');
    }
  }

  Future<int> getStudentsCount() async {
    try {
      final response = await SupabaseConfig.client
          .from(_tableName)
          .select('id');
      return response.length;
    } catch (e) {
      throw Exception('Failed to count students: $e');
    }
  }
}