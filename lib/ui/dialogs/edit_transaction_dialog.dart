import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/transaction.dart';
import '../../l10n/app_localizations.dart';
import '../../logic/goal_summary.dart';
import '../../logic/transaction_rules.dart';
import '../../providers/goal_provider.dart';
import '../l10n_helpers.dart';
import '../widgets/buttons.dart';
import '../widgets/form_fields.dart';
import 'add_saving_dialog.dart' show transactionDateRange;

/// 10 Edit Transaksi: ubah nominal dan tanggal. Catatan tidak diedit.
Future<void> showEditTransactionDialog(
  BuildContext context,
  GoalSummary summary,
  Transaction transaction,
) {
  return showDialog<void>(
    context: context,
    builder: (_) => _EditTransactionDialog(summary: summary, transaction: transaction),
  );
}

class _EditTransactionDialog extends StatefulWidget {
  const _EditTransactionDialog({required this.summary, required this.transaction});

  final GoalSummary summary;
  final Transaction transaction;

  @override
  State<_EditTransactionDialog> createState() => _EditTransactionDialogState();
}

class _EditTransactionDialogState extends State<_EditTransactionDialog> {
  final _amountController = TextEditingController();
  late DateTime _date = DateUtils.dateOnly(widget.transaction.transactionDate);
  bool _initialized = false;
  bool _busy = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _amountController.text = Formatters.plainAmount(
      widget.transaction.amount,
      widget.summary.goal.currency,
      localeOf(context),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.editTransactionTitle,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            AmountField(
              controller: _amountController,
              currency: widget.summary.goal.currency,
              hint: l10n.amountLabel,
            ),
            const SizedBox(height: 12),
            PickerTile(
              label: l10n.dateLabel,
              value: Formatters.shortDate(_date),
              onTap: _pickDate,
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: textTheme.bodySmall?.copyWith(color: AppColors.remaining)),
            ],
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SmallBoxButton(label: l10n.cancel, onPressed: () => Navigator.pop(context)),
                const SizedBox(width: 12),
                SmallBoxButton(label: l10n.save, onPressed: _busy ? null : _save),
              ],
            ),
          ],
        ),
      ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final (first, last) = transactionDateRange(widget.summary.goal.startDate);
    final initial = _date.isBefore(first) ? first : (_date.isAfter(last) ? last : _date);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final tx = widget.transaction;
    final amount = Formatters.parseAmount(
        _amountController.text, widget.summary.goal.currency, localeOf(context));
    if (amount == null || amount <= 0) {
      setState(() => _error = l10n.amountMustBePositive);
      return;
    }
    final now = DateTime.now();
    final sameDay = DateUtils.isSameDay(_date, tx.transactionDate);
    final updated = tx.copyWith(
      amount: amount,
      transactionDate:
          sameDay ? tx.transactionDate : TransactionRules.resolveDate(_date, now),
      updatedAt: now,
    );
    await _run(l10n, () => context.read<GoalProvider>().updateTransaction(updated));
  }

  Future<void> _run(AppLocalizations l10n, Future<void> Function() action) async {
    final navigator = Navigator.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
      navigator.pop();
    } on InsufficientBalanceException {
      _fail(l10n.editMakesBalanceNegative);
    } on DepositNotAllowedException {
      _fail(l10n.depositDisabled);
    } catch (e, st) {
      debugPrint('[EditTransaction] gagal: $e\n$st');
      _fail(l10n.genericError);
    }
  }

  void _fail(String message) {
    if (!mounted) return;
    setState(() {
      _error = message;
      _busy = false;
    });
  }
}
