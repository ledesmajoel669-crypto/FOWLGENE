import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'database.dart';

class FarmState extends ChangeNotifier {
  final FarmDatabase _storage = FarmDatabase.instance;
  final Map<String, List<Map<String, Object?>>> _records = {};
  bool _isFilipino = false;
  bool _ready = false;

  bool get isFilipino => _isFilipino;
  bool get ready => _ready;
  List<Map<String, Object?>> get birds => _records['birds'] ?? [];
  List<Map<String, Object?>> get breeding => _records['breeding'] ?? [];
  List<Map<String, Object?>> get hatches => _records['hatches'] ?? [];
  List<Map<String, Object?>> get health => _records['health'] ?? [];
  List<Map<String, Object?>> get expenses => _records['expenses'] ?? [];

  Future<void> initialize() async {
    for (final table in [
      'birds',
      'breeding',
      'hatches',
      'health',
      'expenses',
    ]) {
      _records[table] = await _storage.rows(table, orderBy: _ordering(table));
    }
    _ready = true;
    notifyListeners();
  }

  String? _ordering(String table) => switch (table) {
    'birds' => 'created_at DESC',
    'breeding' => 'pairing_date DESC',
    'hatches' => 'hatch_date DESC',
    'health' => 'record_date DESC',
    'expenses' => 'record_date DESC',
    _ => null,
  };

  Map<String, Object?>? bird(String? id) {
    if (id == null) return null;
    for (final item in birds) {
      if (item['id'] == id) return item;
    }
    return null;
  }

  Future<void> saveBird(Map<String, Object?> bird) async {
    await _storage.put('birds', bird);
    await _reload();
  }

  Future<void> setArchived(String id, bool archived) async {
    final oldBird = bird(id);
    if (oldBird == null) return;
    await _storage.put('birds', {...oldBird, 'archived': archived ? 1 : 0});
    await _reload();
  }

  Future<void> delete(String table, Object id) async {
    await _storage.remove(table, id);
    await _reload();
  }

  Future<void> saveRecord(
    String table,
    Map<String, Object?> values, {
    int? id,
  }) async {
    await _storage.put(
      table,
      id == null ? values : {...values, 'id': id},
      id: id,
    );
    await _reload();
  }

  Future<String> keepPhoto(String sourcePath) async {
    final directory = await getApplicationDocumentsDirectory();
    final photoDirectory = Directory(p.join(directory.path, 'bird_photos'));
    await photoDirectory.create(recursive: true);
    final extension = p.extension(sourcePath);
    final target = p.join(
      photoDirectory.path,
      '${DateTime.now().microsecondsSinceEpoch}$extension',
    );
    return (await File(sourcePath).copy(target)).path;
  }

  Future<bool> restoreBackup() async {
    final restored = await _storage.restoreBackup();
    if (restored) await _reload();
    return restored;
  }

  Future<bool> exportBackup() => _storage.exportBackup();

  void toggleLanguage() {
    _isFilipino = !_isFilipino;
    notifyListeners();
  }

  Future<void> _reload() async {
    for (final table in _records.keys.toList()) {
      _records[table] = await _storage.rows(table, orderBy: _ordering(table));
    }
    notifyListeners();
  }
}
