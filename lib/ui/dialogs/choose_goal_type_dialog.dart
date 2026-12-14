import 'package:flutter/material.dart';

import '../../data/models/enums.dart';
import '../../l10n/app_localizations.dart';

/// 03 Pilih Jenis Target. Mengembalikan jenis yang dipilih, atau null bila Batal.
Future<GoalType?> showChooseGoalTypeDialog(BuildContext context) {
  return showDialog<GoalType>(
    context: context,
    builder: (dialogContext) {
      final l10n = AppLocalizations.of(dialogContext)!;
      return SimpleDialog(
        title: Text(l10n.chooseGoalType),
        children: [
          _TypeOption(
            type: GoalType.ordinary,
            title: l10n.goalTypeOrdinary,
            description: l10n.goalTypeOrdinaryDesc,
          ),
          _TypeOption(
            type: GoalType.recurring,
            title: l10n.goalTypeRecurring,
            description: l10n.goalTypeRecurringDesc,
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.cancel),
              ),
            ),
          ),
        ],
      );
    },
  );
}

class _TypeOption extends StatelessWidget {
  const _TypeOption({
    required this.type,
    required this.title,
    required this.description,
  });

  final GoalType type;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return SimpleDialogOption(
      onPressed: () => Navigator.pop(context, type),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
      ),
    );
  }
}
