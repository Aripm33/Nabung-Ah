import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/enums.dart';
import '../../data/models/transaction.dart';
import '../../l10n/app_localizations.dart';
import '../../logic/goal_summary.dart';
import '../../logic/transaction_rules.dart';
import '../../providers/goal_provider.dart';
import '../l10n_helpers.dart';
import '../widgets/buttons.dart';
import '../widgets/form_fields.dart';

/// 09 Tambah Tabungan (setor atau tarik).
Future<void> showAddSavingDialog(BuildContext context, GoalSummary summary) {
  return showDialog<void>(
    context: context,
    builder: (_) => _AddSavingDialog(summary: summary),
  );
}

/// Batas tanggal transaksi: tanggal mulai target sampai hari ini (keputusan no. 12).
(DateTime, DateTime) transactionDateRange(DateTime startDate) {
  final today = DateUtils.dateOnly(DateTime.now());
  final start = DateUtils.dateOnly(startDate);
  return (start.isAfter(today) ? today : start, today);
}

class _AddSavingDialog extends StatefulWidget {
  const _AddSavingDialog({required this.summary});

  final GoalSummary summary;

  @override
  State<_AddSavingDialog> createState() => _AddSavingDialogState();
}

class _AddSavingDialogState extends State<_AddSavingDialog> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  late bool _isDeposit = !widget.summary.isCompleted;
  DateTime _date = DateUtils.dateOnly(DateTime.now());
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = localeOf(context);
    final goal = widget.summary.goal;
    final textTheme = Theme.of(context).textTheme;
    final recurring = goal.recurringAmount;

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
            Text(l10n.addSavingTitle,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            TwoOptionToggle(
              leftLabel: l10n.deposit,
              rightLabel: l10n.withdraw,
              leftSelected: _isDeposit,
              leftEnabled: !widget.summary.isCompleted,
              onChanged: (left) => setState(() {
                _isDeposit = left;
                _error = null;
              }),
            ),
            if (widget.summary.isCompleted) ...[
              const SizedBox(height: 6),
              Text(l10n.depositDisabled,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.muted)),
            ],
            const SizedBox(height: 12),
            AmountField(
              controller: _amountController,
              currency: goal.currency,
              hint: l10n.amountLabel,
            ),
            if (goal.isRecurring && recurring != null && _isDeposit) ...[
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  for (final multiple in [1, 2])
                    ActionChip(
                      label: Text(Formatters.plainAmount(
                          recurring * multiple, goal.currency, locale)),
                      onPressed: () => _amountController.text = Formatters.plainAmount(
                          recurring * multiple, goal.currency, locale),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            PickerTile(
              label: l10n.dateLabel,
              value: Formatters.shortDate(_date),
              onTap: _pickDate,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              maxLength: 100,
              decoration: InputDecoration(hintText: l10n.noteLabel, counterText: ''),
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
                SmallBoxButton(label: l10n.save, onPressed: _saving ? null : _save),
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
    final picked = await showDatePicker(
      context: context,
      initialDate: _date.isBefore(first) ? first : _date,
      firstDate: first,
      lastDate: last,
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final locale = localeOf(context);
    final goal = widget.summary.goal;
    final amount = Formatters.parseAmount(_amountController.text, goal.currency, locale);
    if (amount == null || amount <= 0) {
      setState(() => _error = l10n.amountMustBePositive);
      return;
    }
    final now = DateTime.now();
    final note = _noteController.text.trim();
    final tx = Transaction(
      goalId: goal.id!,
      type: _isDeposit ? TransactionType.deposit : TransactionType.withdrawal,
      amount: amount,
      transactionDate: TransactionRules.resolveDate(_date, now),
      note: note.isEmpty ? null : note,
      createdAt: now,
      updatedAt: now,
    );
    final provider = context.read<GoalProvider>();
    final navigator = Navigator.of(context);
    setState(() => _saving = true);
    try {
      await provider.addTransaction(tx);
      navigator.pop();
    } on InsufficientBalanceException {
      _fail(l10n.insufficientBalance);
    } on DepositNotAllowedException {
      _fail(l10n.depositDisabled);
    } catch (e, st) {
      debugPrint('[AddSaving] gagal: $e\n$st');
      _fail(l10n.genericError);
    }
  }

  void _fail(String message) {
    if (!mounted) return;
    setState(() {
      _error = message;
      _saving = false;
    });
  }
}
