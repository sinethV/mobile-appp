import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:classroomkindred/backend/database_migration.dart';

class DatabaseHelper {
  static const _databaseName = 'classroomkindred.db';
  static const _databaseVersion = 1;

  static Database? _database;

  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await DatabaseMigration.createTables(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await DatabaseMigration.migrateToVersion2(db);
    }
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}