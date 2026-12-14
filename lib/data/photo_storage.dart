import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Menyalin foto pilihan pengguna ke folder privat aplikasi, supaya tidak
/// hilang saat cache image_picker dibersihkan. Mengembalikan path baru.
class PhotoStorage {
  PhotoStorage._();

  static Future<String> save(String sourcePath) async {
    final base = await getDatabasesPath();
    final dir = Directory(p.join(base, 'photos'));
    if (!dir.existsSync()) await dir.create(recursive: true);
    final ext = p.extension(sourcePath).isEmpty ? '.jpg' : p.extension(sourcePath);
    final target = p.join(dir.path, 'goal_${DateTime.now().millisecondsSinceEpoch}$ext');
    await File(sourcePath).copy(target);
    return target;
  }
}
