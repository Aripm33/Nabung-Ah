import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'data/database/app_database.dart';
import 'data/repositories/goal_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'data/repositories/sqlite_goal_repository.dart';
import 'data/repositories/sqlite_transaction_repository.dart';
import 'data/repositories/transaction_repository.dart';
import 'logic/goal_calculator.dart';
import 'providers/goal_provider.dart';
import 'providers/settings_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();

  final database = AppDatabase.instance;
  final goalRepository = SqliteGoalRepository(database);
  final transactionRepository = SqliteTransactionRepository(database);

  runApp(
    MultiProvider(
      providers: [
        Provider<GoalRepository>.value(value: goalRepository),
        Provider<TransactionRepository>.value(value: transactionRepository),
        Provider<GoalCalculator>.value(value: const GoalCalculator()),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(SettingsRepository(prefs)),
        ),
        ChangeNotifierProvider(
          create: (_) => GoalProvider(goalRepository)..loadGoals(),
        ),
      ],
      child: const NabungApp(),
    ),
  );
}
