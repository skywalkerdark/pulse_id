import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/measurement.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'pulse_id.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE measurements(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        dateTime TEXT,
        bpm INTEGER,
        tag TEXT
      )
    ''');
  }

  Future<int> insertMeasurement(Measurement measurement) async {
    Database db = await database;
    return await db.insert('measurements', measurement.toMap());
  }

  Future<List<Measurement>> getMeasurements() async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query('measurements', orderBy: 'dateTime DESC');
    return List.generate(maps.length, (i) {
      return Measurement.fromMap(maps[i]);
    });
  }
}
