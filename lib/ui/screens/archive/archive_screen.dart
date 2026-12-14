import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/goal_summary.dart';
import '../../../providers/goal_provider.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/buttons.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/goal_card.dart';

/// 13 Arsip: ketuk kartu untuk mengaktifkan kembali target.
class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final archived = context.watch<GoalProvider>().archivedGoals;

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text(l10n.archiveTitle),
      ),
      body: archived.isEmpty
          ? EmptyState(title: l10n.archiveEmpty, art: EmptyArt.none)
          : ListView.separated(
              padding: const EdgeInsets.only(top: 4, bottom: 24),
              itemCount: archived.length,
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, thickness: 1.5, color: AppColors.track),
              itemBuilder: (context, index) {
                final summary = archived[index];
                return GoalCard(
                  summary: summary,
                  onTap: () => _restore(context, summary),
                );
              },
            ),
    );
  }

  Future<void> _restore(BuildContext context, GoalSummary summary) async {
    final l10n = AppLocalizations.of(context)!;
    final provider = context.read<GoalProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const IconTile(
                      icon: AppIcons.archive,
                      color: AppColors.archiveTile,
                      size: 40,
                      iconSize: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.restoreTitle,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: SmallBoxButton(
                        label: l10n.cancel,
                        onPressed: () => Navigator.pop(ctx, false),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SmallBoxButton(
                        label: l10n.restore,
                        color: AppColors.progress,
                        textColor: AppColors.background,
                        onPressed: () => Navigator.pop(ctx, true),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (confirmed != true) return;
    await provider.restoreGoal(summary.goal.id!);
    messenger.showSnackBar(SnackBar(content: Text(l10n.goalRestored)));
  }
}
