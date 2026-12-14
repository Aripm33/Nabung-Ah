import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/goal_provider.dart';
import '../../dialogs/edit_transaction_dialog.dart';
import '../../widgets/buttons.dart';
import '../../widgets/transaction_tile.dart';

/// 11 Riwayat: seluruh transaksi target, terbaru di atas.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, required this.goalId});

  final int goalId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final summary = context.watch<GoalProvider>().find(goalId);
    final transactions = summary?.transactions ?? const [];

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text(l10n.historyTitle),
      ),
      body: summary == null || transactions.isEmpty
          ? Center(
              child: Text(
                l10n.noTransactions,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.muted),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 12, 24),
              itemCount: transactions.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final tx = transactions[index];
                return TransactionTile(
                  transaction: tx,
                  currency: summary.goal.currency,
                  onEdit: () => showEditTransactionDialog(context, summary, tx),
                );
              },
            ),
    );
  }
}
