import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/post.dart';

class PostsDatabase {
  PostsDatabase._();

  static final PostsDatabase instance = PostsDatabase._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final dbPath = join(databasesPath, 'posts_manager.db');

    return openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE posts(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            body TEXT NOT NULL,
            author TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');

        await db.insert('posts', {
          'title': 'Welcome to Posts Manager',
          'body':
              'This starter record proves the app is reading data from local SQLite storage.',
          'author': 'Lab Demo',
          'created_at': DateTime.now().toIso8601String(),
        });
      },
    );
  }

  Future<List<Post>> getPosts() async {
    final db = await database;
    final maps = await db.query('posts', orderBy: 'id DESC');
    return maps.map(Post.fromMap).toList();
  }

  Future<int> insertPost(Post post) async {
    final db = await database;
    return db.insert(
      'posts',
      post.toMap()..remove('id'),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> updatePost(Post post) async {
    final db = await database;
    return db.update(
      'posts',
      post.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [post.id],
    );
  }

  Future<int> deletePost(int id) async {
    final db = await database;
    return db.delete(
      'posts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
