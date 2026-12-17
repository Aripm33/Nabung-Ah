import 'package:flutter/material.dart';

import '../../ui/screens/archive/archive_screen.dart';
import '../../ui/screens/goal_detail/goal_detail_screen.dart';
import '../../ui/screens/goal_form/goal_form_screen.dart';
import '../../ui/screens/history/history_screen.dart';
import '../../ui/screens/home/home_screen.dart';
import '../../ui/screens/settings/settings_screen.dart';
import '../../ui/screens/splash/splash_screen.dart';

/// Nama rute. Nomor layar mengikuti PRD bagian 5.
/// Dialog (03 Pilih Jenis, 09 Tambah Tabungan, 10 Edit Transaksi) tidak
/// memakai rute; dibuka dengan fungsi di lib/ui/dialogs.
class AppRoutes {
  AppRoutes._();

  static const String home = '/'; // 01, 02
  static const String goalForm = '/goal-form'; // 04, 05, Edit Target
  static const String goalDetail = '/goal-detail'; // 07, 08
  static const String history = '/history'; // 11
  static const String settings = '/settings'; // 12
  static const String archive = '/archive'; // 13
  static const String splash = '/splash';

  static Route<dynamic>? onGenerateRoute(RouteSettings routeSettings) {
    final Widget page;
    switch (routeSettings.name) {
      case splash:
      page = const SplashScreen();
      case home:
        page = const HomeScreen();
      case goalForm:
        page = GoalFormScreen(args: routeSettings.arguments as GoalFormArgs);
      case goalDetail:
        page = GoalDetailScreen(goalId: routeSettings.arguments as int);
      case history:
        page = HistoryScreen(goalId: routeSettings.arguments as int);
      case settings:
        page = const SettingsScreen();
      case archive:
        page = const ArchiveScreen();
      default:
        return null;
    }
    return MaterialPageRoute<void>(builder: (_) => page, settings: routeSettings);
  }
}
