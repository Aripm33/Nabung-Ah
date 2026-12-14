import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/currency.dart';
import '../../data/models/transaction.dart';
import '../../l10n/app_localizations.dart';
import '../l10n_helpers.dart';
import 'app_icon.dart';

/// Satu baris Riwayat: nominal +/−, tanggal dan jam, catatan, ikon edit.
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    required this.currency,
    this.onEdit,
  });

  final Transaction transaction;
  final CurrencyCode currency;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final locale = localeOf(context);
    final color = transaction.isDeposit ? AppColors.collected : AppColors.remaining;
    final note = transaction.note;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Formatters.signedMoney(transaction.signedAmount, currency, locale),
                  style: TextStyle(fontSize: 15, color: color),
                ),
                const SizedBox(height: 3),
                Text(
                  Formatters.dateTime(transaction.transactionDate, locale),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.muted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (note != null && note.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(note, style: const TextStyle(fontSize: 12)),
                ],
              ],
            ),
          ),
          if (onEdit != null)
            IconButton(
              tooltip: AppLocalizations.of(context)!.editTransactionTooltip,
              icon: const AppIcon(AppIcons.edit, size: 22),
              onPressed: onEdit,
            ),
        ],
      ),
    );
  }
}
