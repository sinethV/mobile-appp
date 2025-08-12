import 'package:sqflite/sqflite.dart';
import 'package:classroomkindred/backend/database_helper.dart';
import 'package:classroomkindred/models/student.dart';

class StudentApi {
  static const String tableName = 'students';

  Future<Database> get _db async => await DatabaseHelper.instance.database;

  Future<int> insert(Student student) async {
    final db = await _db;
    return await db.insert(tableName, student.toMap());
  }

  Future<List<Student>> getAll() async {
    final db = await _db;
    final List<Map<String, dynamic>> maps = await db.query(
      tableName,
      orderBy: 'latin_name ASC',
    );

    return List.generate(maps.length, (i) => Student.fromMap(maps[i]));
  }

  Future<Student?> getById(int id) async {
    final db = await _db;
    final List<Map<String, dynamic>> maps = await db.query(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Student.fromMap(maps.first);
    }
    return null;
  }

  Future<int> update(Student student) async {
    final db = await _db;
    return await db.update(
      tableName,
      student.toMap(),
      where: 'id = ?',
      whereArgs: [student.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await _db;
    return await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Student>> searchByName(String query) async {
    final db = await _db;
    final List<Map<String, dynamic>> maps = await db.query(
      tableName,
      where: 'latin_name LIKE ? OR khmer_name LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'latin_name ASC',
    );

    return List.generate(maps.length, (i) => Student.fromMap(maps[i]));
  }

  Future<List<Student>> getByGender(String gender) async {
    final db = await _db;
    final List<Map<String, dynamic>> maps = await db.query(
      tableName,
      where: 'gender = ?',
      whereArgs: [gender],
      orderBy: 'latin_name ASC',
    );

    return List.generate(maps.length, (i) => Student.fromMap(maps[i]));
  }
}