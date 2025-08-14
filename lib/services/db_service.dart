import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:habit_tracker/model/habit.dart';
class DBService {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'habits.db');
    return await openDatabase(
      path,
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE habits(id INTEGER PRIMARY KEY, name TEXT, description TEXT, streak INTEGER, last_completed TEXT)",
        );
      },
      version: 1,
    );
  }

  Future<void> insertHabit(Habit habit) async {
    final dbClient = await db;
    await dbClient.insert('habits', habit.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Habit>> getHabits() async {
    final dbClient = await db;
    final List<Map<String, dynamic>> maps = await dbClient.query('habits');
    return List.generate(maps.length, (i) => Habit.fromJson(maps[i]));
  }
}
