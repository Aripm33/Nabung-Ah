import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'data/database/app_database.dart';
import 'data/demo/demo_goal_repository.dart';
import 'data/demo/demo_store.dart';
import 'data/demo/demo_transaction_repository.dart';
import 'data/repositories/goal_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'data/repositories/sqlite_goal_repository.dart';
import 'data/repositories/sqlite_transaction_repository.dart';
import 'data/repositories/transaction_repository.dart';
import 'logic/goal_calculator.dart';
import 'providers/goal_provider.dart';
import 'providers/settings_provider.dart';
import 'services/reminder_service.dart';

/// Tahap UI: true = data contoh di memori (Nikah, Laptop, Sepatu).
/// Setelah modul SQLite (Anggota 1) selesai, ubah menjadi false.
const bool useDemoData = false;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();

  const calculator = GoalCalculator();
  final GoalRepository goalRepository;
  final TransactionRepository transactionRepository;
  if (useDemoData) {
    final store = DemoStore(calculator);
    goalRepository = DemoGoalRepository(store);
    transactionRepository = DemoTransactionRepository(store);
  } else {
    final database = AppDatabase.instance;
    goalRepository = SqliteGoalRepository(database);
    transactionRepository = SqliteTransactionRepository(database);
  }

  final settingsProvider = SettingsProvider(SettingsRepository(prefs));
  final reminders = ReminderService(
    languageCode: () => settingsProvider.settings.uiLanguageCode,
  );
  try {
    await reminders.init();
  } catch (e) {
    debugPrint('[Reminder] init gagal: $e');
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settingsProvider),
        Provider<ReminderService>.value(value: reminders),
        ChangeNotifierProvider(
          create: (_) => GoalProvider(
            goalRepository: goalRepository,
            transactionRepository: transactionRepository,
            calculator: calculator,
            reminders: reminders,
          )..loadGoals(),
        ),
      ],
      child: const NabungApp(),
    ),
  );
}
