import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:classroomkindred/models/student.dart';

class HttpStudentApi {
  // You can change this to your actual API base URL
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String studentsEndpoint = '/users'; // Using JSONPlaceholder users as students
  
  // For local testing, you can use: http://localhost:3000/students
  // static const String baseUrl = 'http://localhost:3000';
  // static const String studentsEndpoint = '/students';

  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// GET /students - Get all students
  Future<List<Student>> getAll() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$studentsEndpoint'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        
        // Convert JSONPlaceholder users to Student objects
        return jsonData.map((userData) => _convertUserToStudent(userData)).toList();
      } else {
        throw Exception('Failed to load students: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// GET /students/:id - Get student by ID
  Future<Student?> getById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$studentsEndpoint/$id'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return _convertUserToStudent(jsonData);
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception('Failed to load student: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// POST /students - Create new student
  Future<Student> create(Student student) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$studentsEndpoint'),
        headers: headers,
        body: json.encode(student.toJson()),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Student.fromJson(jsonData);
      } else {
        throw Exception('Failed to create student: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// PUT /students/:id - Update existing student
  Future<Student> update(Student student) async {
    if (student.id == null) {
      throw Exception('Student ID is required for update');
    }

    try {
      final response = await http.put(
        Uri.parse('$baseUrl$studentsEndpoint/${student.id}'),
        headers: headers,
        body: json.encode(student.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Student.fromJson(jsonData);
      } else {
        throw Exception('Failed to update student: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// DELETE /students/:id - Delete student
  Future<bool> delete(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl$studentsEndpoint/$id'),
        headers: headers,
      );

      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// GET /students?search=query - Search students by name
  Future<List<Student>> searchByName(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$studentsEndpoint?q=$query'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((userData) => _convertUserToStudent(userData)).toList();
      } else {
        throw Exception('Failed to search students: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  /// GET /students?gender=male/female - Filter by gender
  Future<List<Student>> getByGender(String gender) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$studentsEndpoint?gender=$gender'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((userData) => _convertUserToStudent(userData)).toList();
      } else {
        throw Exception('Failed to filter students: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Helper method to convert JSONPlaceholder user data to Student
  Student _convertUserToStudent(Map<String, dynamic> userData) {
    return Student(
      id: userData['id'],
      khmerName: userData['name'] ?? 'Unknown',
      latinName: userData['username'] ?? 'unknown',
      gender: userData['id'] % 2 == 0 ? 'Female' : 'Male', // Mock gender
      dateOfBirth: DateTime.now().subtract(Duration(days: 20 * 365)), // Mock age
      address: userData['address']?['street'] ?? 'Unknown Address',
      telephone: userData['phone'] ?? 'N/A',
    );
  }
}