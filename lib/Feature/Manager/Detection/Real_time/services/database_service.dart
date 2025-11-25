// lib/services/database_service.dart
import 'package:chainly/Feature/Manager/Detection/Real_time/services/models_constant.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'dart:io';

import '../models/product_track.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final dbPath = path.join(documentsDirectory.path, ModelConstants.dbName);

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE ${ModelConstants.productsTable} (
            product_id TEXT PRIMARY KEY,
            session_id TEXT,
            final_status TEXT,
            max_defects INTEGER,
            first_frame INTEGER,
            last_frame INTEGER,
            frames_seen INTEGER,
            timestamp TEXT,
            snapshot_path TEXT
          )
        ''');
      },
    );
  }

  Future<void> saveOrUpdateProduct({
    required String productId,
    required String sessionId,
    required ProductTrack info,
    required String finalStatus,
  }) async {
    final db = await database;

    final existing = await db.query(
      ModelConstants.productsTable,
      where: 'product_id = ?',
      whereArgs: [productId],
    );

    final data = {
      'session_id': sessionId,
      'final_status': finalStatus,
      'max_defects': info.maxDefects,
      'first_frame': info.firstSeen,
      'last_frame': info.lastSeen,
      'frames_seen': info.framesSeen,
      'timestamp': DateTime.now().toIso8601String(),
      'snapshot_path': null,
    };

    if (existing.isNotEmpty) {
      await db.update(
        ModelConstants.productsTable,
        data,
        where: 'product_id = ?',
        whereArgs: [productId],
      );
    } else {
      data['product_id'] = productId;
      await db.insert(ModelConstants.productsTable, data);
    }
  }
}
