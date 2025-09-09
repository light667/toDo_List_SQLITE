import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  static Database? _database;

  // Récupérer la base de données
  static Future<Database> getDatabase() async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Initialiser la base de données
  static Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'todo.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE todos(id INTEGER PRIMARY KEY AUTOINCREMENT, task TEXT, done INTEGER)',
        );
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute('DROP TABLE IF EXISTS todos');
        await db.execute(
          'CREATE TABLE todos(id INTEGER PRIMARY KEY AUTOINCREMENT, task TEXT, done INTEGER)',
        );
      },
    );
  }

  // Insérer une tâche (CREATE)
  static Future<int> insert(String task) async {
    final db = await getDatabase();
    return await db.insert('todos', {'task': task, 'done': 0});
  }

  // Modifier une tâche (UPDATE)
  static Future<int> update(int id, int done) async {
    final db = await getDatabase();
    return await db.update(
      'todos',
      {'done': done},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Supprimer une tâche (DELETE)
  static Future<int> delete(int id) async {
    final db = await getDatabase();
    return await db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }

  // Récupérer toutes les tâches (READ)
  static Future<List<Map<String, dynamic>>> getList() async {
    final db = await getDatabase();
    return await db.query('todos');
  }
}
