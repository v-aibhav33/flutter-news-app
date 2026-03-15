import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/article_model.dart';

class DBHelper {

  static Database? _database;

  Future<Database> get database async {

    if (_database != null) return _database!;

    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {

    String path = join(await getDatabasesPath(), 'news.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {

        await db.execute(
            '''
          CREATE TABLE articles(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          imageUrl TEXT,
          source TEXT,
          date TEXT,
          description TEXT
          )
          '''
        );
      },
    );
  }

  Future<void> insertArticles(List<Article> articles) async {

    final db = await database;

    for (var article in articles) {

      await db.insert(
        "articles",
        article.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<List<Article>> getArticles() async {

    final db = await database;

    final List<Map<String, dynamic>> maps = await db.query("articles");

    return List.generate(maps.length, (i) {

      return Article.fromMap(maps[i]);

    });
  }
}