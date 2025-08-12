import 'package:classroomkindred/models/student.dart';
import 'package:classroomkindred/backend/student_factory.dart';
import 'package:classroomkindred/backend/supabase_student_api.dart';

class SupabaseDatabaseSeeder {
  static final SupabaseStudentApi _api = SupabaseStudentApi();
  static final StudentFactory _factory = StudentFactory();

  static Future<void> seedStudents({int count = 20}) async {
    try {
      print('🌱 Starting database seeding...');
      
      // Check if students already exist
      final existingStudents = await _api.getAll();
      if (existingStudents.isNotEmpty) {
        print('✅ Database already contains ${existingStudents.length} students. Skipping seeding.');
        return;
      }

      // Generate and insert sample students
      final students = _factory.generateStudents(count);
      
      for (int i = 0; i < students.length; i++) {
        final student = students[i];
        await _api.insert(student);
        print('📝 Inserted student ${i + 1}/$count: ${student.latinName}');
      }

      print('✅ Successfully seeded $count students into Supabase database!');
      
    } catch (e) {
      print('❌ Error seeding database: $e');
      throw Exception('Failed to seed database: $e');
    }
  }

  static Future<void> clearAllStudents() async {
    try {
      print('🧹 Clearing all students...');
      final students = await _api.getAll();
      
      for (final student in students) {
        if (student.id != null) {
          await _api.delete(student.id!);
        }
      }
      
      print('✅ Successfully cleared ${students.length} students from database!');
    } catch (e) {
      print('❌ Error clearing database: $e');
      throw Exception('Failed to clear database: $e');
    }
  }

  static Future<void> reseedDatabase({int count = 20}) async {
    await clearAllStudents();
    await seedStudents(count: count);
  }
}