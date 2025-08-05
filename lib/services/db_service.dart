import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:reflectify/models/journal_entry.dart';

class DBService {
  static Database? _database;

  static Future<Database> _initDB() async {
    final path = await getDatabasesPath();
    final dbPath = join(path, 'journal.db');

    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE journal_entries (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT UNIQUE,
            note TEXT,
            quote TEXT,
            author TEXT
          )
          ''');
      },
    );
  }

  static Future<Database> get database async {
    _database ??= await _initDB();
    return _database!;
  }

  static Future<void> insertEntry(JournalEntry entry) async {
    final db = await database;
    await db.insert(
      'journal_entries',
      entry.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<void> updateEntry(JournalEntry entry) async {
    final db = await database;
    await db.update(
      'journal_entries',
      entry.toMap(),
      where: 'id = ?',
      whereArgs: [entry.id],
    );
  }

  static Future<List<JournalEntry>> getAllEntries() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'journal_entries',
      orderBy: 'date DESC',
    );

    return List.generate(maps.length, (i) => JournalEntry.fromMap(maps[i]));
  }
}
