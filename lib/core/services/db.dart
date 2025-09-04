import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:tour/features/content/data/models/content_model.dart';

class DbService {
  static final DbService instance = DbService._init();
  static Database? _database;

  DbService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('contents_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE contents (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        image TEXT,
        location TEXT,
        description TEXT,
        is_archive INTEGER,
        date TEXT
      )
    ''');
  }

  // Note operations
  Future<int> createContent(ContentModel content) async =>
      await _database!.insert('contents', content.toMap());
  Future<List<ContentModel>> getContents() async => (await _database!
          .query('contents', ))
      .map((e) => ContentModel.fromMap(e))
      .toList();


  Future<int> updateContent(ContentModel content) async =>
      await _database!.update(
        'contents',
        content.toMap(),
        where: 'id = ?',
        whereArgs: [content.id],
      );

  Future<int> archiveContent(int contentId) async => await _database!.update(
        'contents',
        {'is_archive': 1},
        where: 'id = ?',
        whereArgs: [contentId],
      );
  Future<int> unArchiveContent(int contentId) async => await _database!.update(
        'contents',
        {'is_archive': 0},
        where: 'id = ?',
        whereArgs: [contentId],
      );
  Future<int> deleteContent(int id) async =>
      await _database!.delete('contents', where: 'id = ?', whereArgs: [id]);
}
