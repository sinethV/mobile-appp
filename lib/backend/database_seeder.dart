import 'package:classroomkindred/backend/student_factory.dart';
import 'package:classroomkindred/services/student_service.dart';

class DatabaseSeeder {
  static Future<void> seedStudents() async {
    final service = StudentService();
    
    // Check if database already has data
    final existingStudents = await service.getAllStudents();
    if (existingStudents.isNotEmpty) {
      print('Database already seeded with ${existingStudents.length} students');
      return;
    }

    // Generate and insert sample students
    final students = StudentFactory.createStudents(20);
    
    for (final student in students) {
      await service.insertStudent(student);
    }
    
    print('Successfully seeded database with ${students.length} students');
  }
}