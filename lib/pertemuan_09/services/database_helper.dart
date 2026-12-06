// ============================================
// DATABASE HELPER (SQLite)
// Pertemuan 09 - Local Persistence Flutter
// ============================================
//
// Singleton class untuk mengelola database SQLite.
// Menggunakan sqflite + path packages.

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/note_model.dart';

class DatabaseHelper {
  // Singleton pattern
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  /// Getter untuk database (lazy initialization)
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  /// Inisialisasi database
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'notes.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  /// Buat tabel saat database pertama dibuat
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT,
        createdAt TEXT NOT NULL,
        isPinned INTEGER DEFAULT 0
      )
    ''');
  }

  /// Handle upgrade database (jika versi naik)
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Contoh: jika dari versi 1 ke 2, tambah kolom baru
    // if (oldVersion < 2) {
    //   await db.execute('ALTER TABLE notes ADD COLUMN category TEXT');
    // }
  }

  // ============================================
  // CRUD OPERATIONS
  // ============================================

  /// CREATE: Tambah note baru
  Future<int> insertNote(Note note) async {
    final db = await database;
    return db.insert(
      'notes',
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// READ: Ambil semua notes
  Future<List<Note>> getNotes() async {
    final db = await database;
    final maps = await db.query(
      'notes',
      orderBy: 'isPinned DESC, createdAt DESC',
    );
    return maps.map(Note.fromMap).toList();
  }

  /// READ: Ambil note berdasarkan ID
  Future<Note?> getNoteById(int id) async {
    final db = await database;
    final maps = await db.query(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return Note.fromMap(maps.first);
  }

  /// READ: Cari notes berdasarkan keyword
  Future<List<Note>> searchNotes(String keyword) async {
    final db = await database;
    final maps = await db.query(
      'notes',
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$keyword%', '%$keyword%'],
      orderBy: 'isPinned DESC, createdAt DESC',
    );
    return maps.map(Note.fromMap).toList();
  }

  /// UPDATE: Perbarui note
  Future<int> updateNote(Note note) async {
    final db = await database;
    return db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  /// DELETE: Hapus note berdasarkan ID
  Future<int> deleteNote(int id) async {
    final db = await database;
    return db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// DELETE: Hapus semua notes
  Future<int> deleteAllNotes() async {
    final db = await database;
    return db.delete('notes');
  }

  /// COUNT: Hitung jumlah notes
  Future<int> getNotesCount() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM notes');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Toggle pin status
  Future<void> togglePin(int id) async {
    final db = await database;
    final note = await getNoteById(id);
    if (note != null) {
      await db.update(
        'notes',
        {'isPinned': note.isPinned ? 0 : 1},
        where: 'id = ?',
        whereArgs: [id],
      );
    }
  }

  /// Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}
