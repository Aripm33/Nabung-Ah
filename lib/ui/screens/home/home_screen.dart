import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../data/models/goal.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/goal_provider.dart';
import '../../dialogs/choose_goal_type_dialog.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/goal_card.dart';
import '../goal_form/goal_form_screen.dart';

/// 01 Beranda: Berjalan dan 02 Beranda: Selesai. Pemilik: Anggota 2.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  bool get _isOngoingTab => _tabIndex == 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.watch<GoalProvider>();
    final goals = _isOngoingTab ? provider.activeGoals : provider.completedGoals;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: l10n.openSettings,
          onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
        ),
        title: Text(l10n.appTitle),
      ),
      body: _buildBody(context, l10n, provider, goals),
      floatingActionButton: _isOngoingTab
          ? FloatingActionButton(
              tooltip: l10n.addGoal,
              onPressed: _onAddGoal,
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (index) => setState(() => _tabIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.savings_outlined),
            label: l10n.tabOngoing,
          ),
          NavigationDestination(
            icon: const Icon(Icons.check_circle_outline),
            label: l10n.tabCompleted,
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    GoalProvider provider,
    List<Goal> goals,
  ) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.error != null) {
      return Center(child: Text(l10n.loadError));
    }
    if (goals.isEmpty) {
      return EmptyState(
        title: _isOngoingTab ? l10n.emptyOngoingTitle : l10n.emptyCompletedTitle,
        subtitle:
            _isOngoingTab ? l10n.emptyOngoingSubtitle : l10n.emptyCompletedSubtitle,
      );
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Chip(
            label: Text(
              _isOngoingTab
                  ? l10n.ongoingCount(goals.length)
                  : l10n.completedCount(goals.length),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
            itemCount: goals.length,
            itemBuilder: (context, index) => GoalCard(goal: goals[index]),
          ),
        ),
      ],
    );
  }

  Future<void> _onAddGoal() async {
    final type = await showChooseGoalTypeDialog(context);
    if (type == null || !mounted) return;
    await Navigator.pushNamed(
      context,
      AppRoutes.goalForm,
      arguments: GoalFormArgs(type: type),
    );
    if (!mounted) return;
    await context.read<GoalProvider>().loadGoals();
  }
}
