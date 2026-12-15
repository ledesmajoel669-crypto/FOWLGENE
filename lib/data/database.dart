import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class FarmDatabase {
  FarmDatabase._();

  static final FarmDatabase instance = FarmDatabase._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    if (!kIsWeb && Platform.isWindows) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
    final directory = await getApplicationDocumentsDirectory();
    final path = p.join(directory.path, 'fowlgene_records.db');
    _database = await openDatabase(
      path,
      version: 1,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE birds (
            id TEXT PRIMARY KEY, name TEXT NOT NULL, sex TEXT NOT NULL,
            breed TEXT, hatch_date TEXT, father_id TEXT, mother_id TEXT,
            photo_path TEXT, remarks TEXT, archived INTEGER NOT NULL DEFAULT 0,
            created_at TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE breeding (
            id INTEGER PRIMARY KEY AUTOINCREMENT, cock_id TEXT NOT NULL,
            hen_id TEXT NOT NULL, pairing_date TEXT NOT NULL, notes TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE hatches (
            id INTEGER PRIMARY KEY AUTOINCREMENT, breeding_id INTEGER,
            egg_count INTEGER NOT NULL DEFAULT 0, hatch_date TEXT NOT NULL,
            chick_count INTEGER NOT NULL DEFAULT 0, notes TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE health (
            id INTEGER PRIMARY KEY AUTOINCREMENT, bird_id TEXT NOT NULL,
            record_date TEXT NOT NULL, observation TEXT, vaccination TEXT, notes TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE expenses (
            id INTEGER PRIMARY KEY AUTOINCREMENT, description TEXT NOT NULL,
            category TEXT, amount REAL NOT NULL DEFAULT 0, record_date TEXT NOT NULL,
            notes TEXT
          )
        ''');
      },
    );
    return _database!;
  }

  Future<List<Map<String, Object?>>> rows(
    String table, {
    String? orderBy,
  }) async {
    return (await database).query(table, orderBy: orderBy);
  }

  Future<int> put(
    String table,
    Map<String, Object?> values, {
    Object? id,
  }) async {
    final db = await database;
    final key = table == 'birds' ? values['id'] : id;
    if (key == null) {
      return db.insert(table, values);
    }
    await db.insert(
      table,
      values,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    return key is int ? key : 0;
  }

  Future<void> remove(String table, Object id) async {
    await (await database).delete(
      table,
      where: table == 'birds' ? 'id = ?' : 'id = ?',
      whereArgs: [id],
    );
  }

  Future<bool> exportBackup() async {
    final data = <String, Object?>{};
    for (final table in [
      'birds',
      'breeding',
      'hatches',
      'health',
      'expenses',
    ]) {
      data[table] = await rows(table);
    }
    final photos = <String, String>{};
    for (final bird in data['birds'] as List<Map<String, Object?>>) {
      final path = bird['photo_path'] as String?;
      if (path == null || path.isEmpty) continue;
      final photo = File(path);
      if (!await photo.exists()) {
        throw FileSystemException(
          'A saved bird photo could not be found.',
          path,
        );
      }
      photos['${bird['id']}'] = base64Encode(await photo.readAsBytes());
    }
    data['photos'] = photos;
    final path = await FilePicker.saveFile(
      dialogTitle: 'Save FowlGen backup',
      fileName:
          'fowlgen-backup-${DateTime.now().toIso8601String().substring(0, 10)}.json',
      bytes: Uint8List.fromList(utf8.encode(jsonEncode(data))),
      windowsOptions: const WindowsOptions(saveExtensions: ['json']),
      linuxOptions: const LinuxOptions(saveExtensions: ['json']),
    );
    return path != null;
  }

  Future<bool> restoreBackup() async {
    final results = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (results.isEmpty) return false;
    final decoded = jsonDecode(utf8.decode(await results.single.readAsBytes()));
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('This file is not a FowlGen backup.');
    }
    const tables = ['birds', 'breeding', 'hatches', 'health', 'expenses'];
    for (final table in tables) {
      if (decoded[table] is! List) {
        throw const FormatException('This backup is missing farm records.');
      }
    }
    final photoPayload = decoded['photos'];
    if (photoPayload != null && photoPayload is! Map<String, dynamic>) {
      throw const FormatException('The photo data in this backup is invalid.');
    }
    final photoBytes = <String, Uint8List>{};
    if (photoPayload is Map<String, dynamic>) {
      for (final entry in photoPayload.entries) {
        if (entry.value is! String) {
          throw const FormatException('A saved bird photo is invalid.');
        }
        photoBytes[entry.key] = base64Decode(entry.value as String);
      }
    }
    final documents = await getApplicationDocumentsDirectory();
    final photoDirectory = Directory(p.join(documents.path, 'bird_photos'));
    await photoDirectory.create(recursive: true);
    final photoPaths = <String, String>{};
    for (final entry in photoBytes.entries) {
      final destination = p.join(
        photoDirectory.path,
        '${DateTime.now().microsecondsSinceEpoch}_${photoPaths.length}.jpg',
      );
      await File(destination).writeAsBytes(entry.value, flush: true);
      photoPaths[entry.key] = destination;
    }
    final db = await database;
    await db.transaction((txn) async {
      for (final table in tables.reversed) {
        await txn.delete(table);
      }
      for (final table in tables) {
        for (final row in decoded[table] as List) {
          if (row is! Map) {
            throw const FormatException('A backup record is invalid.');
          }
          final values = Map<String, Object?>.from(row);
          if (table == 'birds' && photoPaths.containsKey(values['id'])) {
            values['photo_path'] = photoPaths[values['id']];
          }
          await txn.insert(table, values);
        }
      }
    });
    return true;
  }
}
