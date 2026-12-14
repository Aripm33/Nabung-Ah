import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/goal_summary.dart';
import '../../../providers/goal_provider.dart';
import '../../dialogs/choose_goal_type_dialog.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/goal_card.dart';
import '../goal_form/goal_form_screen.dart';

/// 01 Beranda: Berjalan dan 02 Beranda: Selesai.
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
          icon: const AppIcon(AppIcons.menu, size: 28),
          tooltip: l10n.openSettings,
          onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
        ),
        title: Text(
          l10n.appTitle,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        bottom: goals.isEmpty
            ? null
            : PreferredSize(
                preferredSize: const Size.fromHeight(32),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _CountChip(
                    text: _isOngoingTab
                        ? l10n.ongoingCount(goals.length)
                        : l10n.completedCount(goals.length),
                    color: _isOngoingTab ? AppColors.blue : AppColors.progress,
                  ),
                ),
              ),
      ),
      body: _buildBody(l10n, provider, goals),
      floatingActionButton: _isOngoingTab
          ? CircleAssetButton(
              icon: AppIcons.add,
              tooltip: l10n.addGoal,
              diameter: 48,
              iconSize: 22,
              onPressed: _onAddGoal,
            )
          : null,
      bottomNavigationBar: _BottomNav(
        index: _tabIndex,
        ongoingLabel: l10n.tabOngoing,
        completedLabel: l10n.tabCompleted,
        onChanged: (index) => setState(() => _tabIndex = index),
      ),
    );
  }

  Widget _buildBody(
    AppLocalizations l10n,
    GoalProvider provider,
    List<GoalSummary> goals,
  ) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.error != null) {
      return Center(child: Text(l10n.loadError));
    }
    if (goals.isEmpty) {
      return EmptyState(
        art: _isOngoingTab ? EmptyArt.ongoing : EmptyArt.completed,
        title: _isOngoingTab ? l10n.emptyOngoingTitle : l10n.emptyCompletedTitle,
        subtitle:
            _isOngoingTab ? l10n.emptyOngoingSubtitle : l10n.emptyCompletedSubtitle,
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.only(top: 4, bottom: 96),
      itemCount: goals.length,
      separatorBuilder: (context, index) =>
          const Divider(height: 1, thickness: 1.5, color: AppColors.track),
      itemBuilder: (context, index) {
        final summary = goals[index];
        return GoalCard(
          summary: summary,
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.goalDetail,
            arguments: summary.goal.id,
          ),
        );
      },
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
  }
}

class _CountChip extends StatelessWidget {
  const _CountChip({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .labelMedium
            ?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}


/// Navigasi bawah dua tab seperti wireframe.
class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.index,
    required this.ongoingLabel,
    required this.completedLabel,
    required this.onChanged,
  });

  final int index;
  final String ongoingLabel;
  final String completedLabel;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget item(int i, String label, String activeIcon, String inactiveIcon) {
      final selected = index == i;
      return Expanded(
        child: InkWell(
          onTap: () => onChanged(i),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(selected ? activeIcon : inactiveIcon, size: 24),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(top: BorderSide(color: AppColors.text, width: 1.5)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            item(0, ongoingLabel, AppIcons.navOngoing, AppIcons.navInactiveOngoing),
            item(1, completedLabel, AppIcons.navCompleted, AppIcons.navInactiveCompleted),
          ],
        ),
      ),
    );
  }
}
