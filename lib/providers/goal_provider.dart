import 'package:flutter/foundation.dart';

import '../data/models/enums.dart';
import '../data/models/goal.dart';
import '../data/repositories/goal_repository.dart';

/// State daftar target untuk Beranda. Pemilik: Anggota 2.
/// Provider hanya memanggil repository; aturan bisnis tetap di lapisan logic.
class GoalProvider extends ChangeNotifier {
  GoalProvider(this._goalRepository);

  final GoalRepository _goalRepository;

  List<Goal> _activeGoals = const [];
  List<Goal> _completedGoals = const [];
  bool _isLoading = true;
  Object? _error;

  List<Goal> get activeGoals => _activeGoals;
  List<Goal> get completedGoals => _completedGoals;
  bool get isLoading => _isLoading;
  Object? get error => _error;

  Future<void> loadGoals() async {
    try {
      final results = await Future.wait([
        _goalRepository.getGoals(GoalStatus.active),
        _goalRepository.getGoals(GoalStatus.completed),
      ]);
      _activeGoals = results[0];
      _completedGoals = results[1];
      _error = null;
    } catch (e) {
      _error = e;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
