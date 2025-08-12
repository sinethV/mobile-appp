import 'package:classroomkindred/models/student.dart';

abstract class StudentApi {
  Future<String> insert(Student student);
  Future<List<Student>> getAll();
  Future<Student?> getById(String id);
  Future<void> update(String id, Student student);
  Future<void> delete(String id);
}