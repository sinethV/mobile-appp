import 'dart:convert';
import 'package:classroomkindred/models/student.dart';
import 'package:classroomkindred/backend/student_factory.dart';

/// Mock API that simulates HTTP responses for testing
/// Perfect for development and API testing without backend server
class MockStudentApi {
  static final MockStudentApi _instance = MockStudentApi._internal();
  factory MockStudentApi() => _instance;
  MockStudentApi._internal();

  // In-memory storage
  final List<Student> _students = [];
  int _nextId = 1;

  // Initialize with sample data
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    
    // Add sample students using factory
    for (int i = 0; i < 10; i++) {
      final student = StudentFactory.createStudent().copyWith(id: _nextId.toString());
      _nextId++;
      _students.add(student);
    }
    _initialized = true;
  }

  /// GET /api/students - Get all students
  Future<List<Student>> getAll() async {
    await _ensureInitialized();
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 500));
    return List.from(_students)..sort((a, b) => a.latinName.compareTo(b.latinName));
  }

  /// GET /api/students/:id - Get student by ID
  Future<Student?> getById(String id) async {
    await _ensureInitialized();
    await Future.delayed(Duration(milliseconds: 300));
    
    try {
      return _students.firstWhere((student) => student.id == id);
    } catch (e) {
      return null;
    }
  }

  /// POST /api/students - Create new student
  Future<Student> create(Student student) async {
    await _ensureInitialized();
    await Future.delayed(Duration(milliseconds: 800));
    
    final newStudent = student.copyWith(id: _nextId.toString());
    _nextId++;
    _students.add(newStudent);
    return newStudent;
  }

  /// PUT /api/students/:id - Update existing student
  Future<Student> update(Student student) async {
    await _ensureInitialized();
    await Future.delayed(Duration(milliseconds: 700));
    
    if (student.id == null) {
      throw Exception('Student ID is required for update');
    }

    final index = _students.indexWhere((s) => s.id == student.id);
    if (index == -1) {
      throw Exception('Student not found');
    }

    _students[index] = student;
    return student;
  }

  /// DELETE /api/students/:id - Delete student
  Future<bool> delete(String id) async {
    await _ensureInitialized();
    await Future.delayed(Duration(milliseconds: 400));
    
    final index = _students.indexWhere((student) => student.id == id);
    if (index == -1) {
      return false;
    }

    _students.removeAt(index);
    return true;
  }

  /// GET /api/students/search?q=query - Search students by name
  Future<List<Student>> searchByName(String query) async {
    await _ensureInitialized();
    await Future.delayed(Duration(milliseconds: 400));
    
    final lowerQuery = query.toLowerCase();
    return _students.where((student) {
      return student.latinName.toLowerCase().contains(lowerQuery) ||
             student.khmerName.toLowerCase().contains(lowerQuery);
    }).toList()..sort((a, b) => a.latinName.compareTo(b.latinName));
  }

  /// GET /api/students/filter?gender=male/female - Filter by gender
  Future<List<Student>> getByGender(String gender) async {
    await _ensureInitialized();
    await Future.delayed(Duration(milliseconds: 400));
    
    return _students.where((student) {
      return student.gender.toLowerCase() == gender.toLowerCase();
    }).toList()..sort((a, b) => a.latinName.compareTo(b.latinName));
  }

  /// GET /api/students/stats - Get statistics
  Future<Map<String, dynamic>> getStatistics() async {
    await _ensureInitialized();
    await Future.delayed(Duration(milliseconds: 300));
    
    final maleCount = _students.where((s) => s.gender.toLowerCase() == 'male').length;
    final femaleCount = _students.where((s) => s.gender.toLowerCase() == 'female').length;
    
    return {
      'total': _students.length,
      'male': maleCount,
      'female': femaleCount,
      'average_age': _calculateAverageAge(),
    };
  }

  /// Bulk operations for testing
  Future<List<Student>> bulkCreate(List<Student> students) async {
    await _ensureInitialized();
    await Future.delayed(Duration(milliseconds: 1200));
    
    final newStudents = <Student>[];
    for (final student in students) {
      final newStudent = student.copyWith(id: _nextId.toString());
      _nextId++;
      _students.add(newStudent);
      newStudents.add(newStudent);
    }
    return newStudents;
  }

  /// Reset data for testing
  Future<void> reset() async {
    _students.clear();
    _nextId = 1;
    _initialized = false;
    await _ensureInitialized();
  }

  double _calculateAverageAge() {
    if (_students.isEmpty) return 0.0;
    
    final now = DateTime.now();
    final totalAge = _students.fold(0, (sum, student) {
      final age = now.difference(student.dateOfBirth).inDays ~/ 365;
      return sum + age;
    });
    
    return totalAge / _students.length;
  }

  // API Response simulation helpers
  Map<String, dynamic> _wrapResponse(dynamic data, {int statusCode = 200}) {
    return {
      'status_code': statusCode,
      'success': statusCode >= 200 && statusCode < 300,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  Map<String, dynamic> _errorResponse(String message, {int statusCode = 500}) {
    return {
      'status_code': statusCode,
      'success': false,
      'error': message,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }
}