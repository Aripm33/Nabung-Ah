import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/goal.dart';
import '../../../l10n/app_localizations.dart';
import '../../../logic/goal_summary.dart';
import '../../../providers/goal_provider.dart';
import '../../dialogs/add_saving_dialog.dart';
import '../../dialogs/edit_transaction_dialog.dart';
import '../../l10n_helpers.dart';
import '../../widgets/app_box.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/buttons.dart';
import '../../widgets/form_fields.dart';
import '../../widgets/goal_visuals.dart';
import '../../widgets/transaction_tile.dart';
import '../goal_form/goal_form_screen.dart';
/// Jumlah transaksi terbaru yang tampil di Detail. Lebih dari ini,
/// muncul tombol "Lihat semua" ke layar Riwayat.
const int maxRecentTransactions = 6;

/// 07 Detail Target Biasa dan 08 Detail Target Berkala.
class GoalDetailScreen extends StatelessWidget {
  const GoalDetailScreen({super.key, required this.goalId});

  final int goalId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final summary = context.watch<GoalProvider>().find(goalId);

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text(l10n.goalDetailTitle),
        actions: summary == null
            ? null
            : [
                CircleAssetButton(
                  icon: AppIcons.edit,
                  tooltip: l10n.editTarget,
                  diameter: 36,
                  iconSize: 18,
                  onPressed: () => Navigator.pushNamed(
                    context,
                    AppRoutes.goalForm,
                    arguments: GoalFormArgs(type: summary.goal.type, goal: summary.goal),
                  ),
                ),
                const SizedBox(width: 10),
                CircleAssetButton(
                  icon: AppIcons.menu,
                  tooltip: l10n.moreActions,
                  diameter: 36,
                  iconSize: 18,
                  onPressed: () => _showGoalMenu(context, summary.goal),
                ),
                const SizedBox(width: 16),
              ],
      ),
      body: summary == null ? const SizedBox.shrink() : _DetailBody(summary: summary),
    );
  }
}

/// Menu ☰: Arsip atau Hapus (seperti desain Figma).
Future<void> _showGoalMenu(BuildContext context, Goal goal) async {
  final l10n = AppLocalizations.of(context)!;
  final provider = context.read<GoalProvider>();
  final messenger = ScaffoldMessenger.of(context);
  final navigator = Navigator.of(context);

  final choice = await showDialog<String>(
    context: context,
    builder: (ctx) => Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _MenuOption(
                icon: AppIcons.archive,
                color: AppColors.archiveTile,
                title: l10n.archiveAction,
                description: l10n.archiveOptionDesc,
                onTap: () => Navigator.pop(ctx, 'archive'),
              ),
              const SizedBox(height: 10),
              _MenuOption(
                icon: AppIcons.remove,
                color: AppColors.deleteTile,
                title: l10n.deleteOption,
                description: l10n.deleteOptionDesc,
                onTap: () => Navigator.pop(ctx, 'delete'),
              ),
              const SizedBox(height: 12),
              SmallBoxButton(label: l10n.cancel, onPressed: () => Navigator.pop(ctx)),
            ],
          ),
        ),
      ),
    ),
  );

  if (choice == 'archive') {
    await provider.archiveGoal(goal.id!);
    navigator.pop();
    messenger.showSnackBar(SnackBar(content: Text(l10n.goalArchived)));
  } else if (choice == 'delete') {
    if (!context.mounted) return;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.deletePermanentTitle,
      message: l10n.deletePermanentMessage(goal.name),
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      destructive: true,
    );
    if (!confirmed) return;
    await provider.deleteGoalPermanently(goal.id!);
    navigator.pop();
    messenger.showSnackBar(SnackBar(content: Text(l10n.goalDeleted)));
  }
}

class _MenuOption extends StatelessWidget {
  const _MenuOption({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final String icon;
  final Color color;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppBox(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
      child: Row(
        children: [
          IconTile(icon: icon, color: color, size: 36, iconSize: 20, bordered: false),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(description,
                    style: const TextStyle(fontSize: 11, color: AppColors.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.summary});

  final GoalSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = localeOf(context);
    final goal = summary.goal;
    final recent = summary.transactions.take(maxRecentTransactions).toList();
    final frequency = goal.frequency;
    final recurring = goal.recurringAmount;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
      children: [
        AppPanel(
          padding: const EdgeInsets.fromLTRB(10, 10, 10, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1.4,
                child: GoalImage(
                  goal: goal,
                  width: double.infinity,
                  height: double.infinity,
                  iconSize: 72,
                  radius: 14,
                  centerArt: true,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            goal.name,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                          ),
                        ),
                        if (goal.isRecurring) const RecurringPill(),
                      ],
                    ),
                    if (summary.isCompleted)
                      Text(
                        Formatters.money(summary.balance, goal.currency, locale),
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
                      )
                    else ...[
                      const SizedBox(height: 10),
                      IntrinsicHeight(
                        child: Row(
                          children: [
                            Expanded(
                              child: _AmountColumn(
                                label: l10n.collectedLabel,
                                value: Formatters.money(summary.balance, goal.currency, locale),
                                color: AppColors.collected,
                              ),
                            ),
                            const VerticalDivider(
                                color: AppColors.muted, width: 16, indent: 2, endIndent: 24),
                            Expanded(
                              child: _AmountColumn(
                                label: l10n.remainingLabel,
                                value:
                                    Formatters.money(summary.remaining, goal.currency, locale),
                                color: AppColors.remaining,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    _InfoRow(
                      label: l10n.createdLabel,
                      value: Formatters.date(goal.startDate, locale),
                    ),
                    if (frequency != null && summary.estimateUnits != null) ...[
                      const SizedBox(height: 8),
                      _InfoRow(
                        label: l10n.estimateLabel,
                        value: l10n.estimateLeft(
                            l10n.duration(frequency, summary.estimateUnits!)),
                      ),
                    ],
                    if (frequency != null && summary.achievedUnits != null) ...[
                      const SizedBox(height: 8),
                      _InfoRow(
                        label: l10n.achievedLabel,
                        value: l10n.duration(frequency, summary.achievedUnits!),
                      ),
                    ],
                    if (frequency != null && recurring != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        '${Formatters.money(recurring, goal.currency, locale)} '
                        '${l10n.frequencyLabel(frequency)}',
                        style: const TextStyle(fontSize: 15, color: AppColors.muted),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: ProgressLine(value: summary.progress)),
                        const SizedBox(width: 8),
                        Text(
                          '${summary.percent}%',
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    if (frequency != null) ...[
                      const SizedBox(height: 14),
                      Text(
                        _recurringMessage(l10n, locale, frequency),
                        style: const TextStyle(fontSize: 14, height: 1.6),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        OutlineBoxButton(
          label: l10n.addSavingButton,
          onPressed: () => showAddSavingDialog(context, summary),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.historyTitle,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
            if (summary.transactions.length > recent.length)
              TextButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.history, arguments: goal.id),
                child: Text(l10n.seeAll),
              ),
          ],
        ),
        if (recent.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              l10n.noTransactions,
              style: const TextStyle(fontSize: 14, color: AppColors.muted),
            ),
          ),
        for (final tx in recent)
          TransactionTile(
            transaction: tx,
            currency: goal.currency,
            onEdit: () => showEditTransactionDialog(context, summary, tx),
          ),
      ],
    );
  }

  String _recurringMessage(AppLocalizations l10n, String locale, Frequency frequency) {
    final goal = summary.goal;
    if (summary.isCompleted) return l10n.congratulations;
    final amount = Formatters.money(goal.recurringAmount ?? 0, goal.currency, locale);
    final total = l10n.duration(frequency, summary.estimateUnits ?? 0);
    return l10n.recurringInfo(amount, l10n.period(frequency), total);
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  static const style = TextStyle(fontSize: 11, color: AppColors.muted);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: style),
        const SizedBox(width: 12),
        Expanded(child: Text(value, style: style, textAlign: TextAlign.end)),
      ],
    );
  }
}

class _AmountColumn extends StatelessWidget {
  const _AmountColumn({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: AppColors.muted)),
        const SizedBox(height: 6),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(value, style: TextStyle(fontSize: 19, color: color)),
        ),
      ],
    );
  }
}
