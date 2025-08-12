import 'package:sqflite/sqflite.dart';

class DatabaseMigration {
  static Future<void> createTables(Database db) async {
    await db.execute('''
      CREATE TABLE students (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        khmer_name TEXT NOT NULL,
        latin_name TEXT NOT NULL,
        gender TEXT NOT NULL,
        date_of_birth TEXT NOT NULL,
        address TEXT NOT NULL,
        telephone TEXT NOT NULL,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');
  }

  static Future<void> migrateToVersion2(Database db) async {
    // Future migration example
    await db.execute('ALTER TABLE students ADD COLUMN profile_image TEXT');
  }
}