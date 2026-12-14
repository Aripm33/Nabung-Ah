import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// Pembuka database SQLite Nabung. Skema versi 1 (keputusan no. 7).
///
/// Mengubah skema = naikkan [version] lalu tambahkan langkah di [_onUpgrade].
/// Perubahan skema harus disepakati berdua.
class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();

  static const String fileName = 'nabung.db';
  static const int version = 1;

  static const String goalsTable = 'goals';
  static const String transactionsTable = 'transactions';

  Database? _db;

  Future<Database> get database async => _db ??= await _open();

  Future<Database> _open() async {
    final dir = await getDatabasesPath();
    return openDatabase(
      p.join(dir, fileName),
      version: version,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    final batch = db.batch();
    batch.execute('''
      CREATE TABLE $goalsTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        type TEXT NOT NULL CHECK (type IN ('ordinary', 'recurring')),
        target_amount INTEGER NOT NULL CHECK (target_amount > 0),
        currency_code TEXT NOT NULL CHECK (currency_code IN ('IDR', 'GBP', 'EUR', 'MYR')),
        start_date INTEGER NOT NULL,
        frequency TEXT CHECK (frequency IN ('daily', 'weekly', 'monthly')),
        recurring_amount INTEGER,
        reminder_enabled INTEGER NOT NULL DEFAULT 0,
        reminder_time TEXT NOT NULL DEFAULT '08:00',
        status TEXT NOT NULL DEFAULT 'active'
          CHECK (status IN ('active', 'completed', 'archived')),
        archived_previous_status TEXT
          CHECK (archived_previous_status IN ('active', 'completed')),
        photo_path TEXT,
        color_value INTEGER NOT NULL,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        CHECK (type = 'ordinary'
               OR (frequency IS NOT NULL AND recurring_amount > 0))
      )
    ''');
    batch.execute('''
      CREATE TABLE $transactionsTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        goal_id INTEGER NOT NULL
          REFERENCES $goalsTable (id) ON DELETE CASCADE,
        type TEXT NOT NULL CHECK (type IN ('deposit', 'withdrawal')),
        amount INTEGER NOT NULL CHECK (amount > 0),
        transaction_date INTEGER NOT NULL,
        note TEXT,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');
    batch.execute('''
      CREATE INDEX idx_transactions_goal_date
      ON $transactionsTable (goal_id, transaction_date, created_at)
    ''');
    batch.execute('CREATE INDEX idx_goals_status ON $goalsTable (status, created_at)');
    await batch.commit(noResult: true);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Jalankan langkah migrasi satu per satu, misalnya:
    // for (var v = oldVersion + 1; v <= newVersion; v++) {
    //   switch (v) {
    //     case 2:
    //       await db.execute('ALTER TABLE goals ADD COLUMN ...');
    //   }
    // }
  }

  /// Untuk unit test atau reset data saat pengembangan.
  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}
