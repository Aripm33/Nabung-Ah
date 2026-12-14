import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/enums.dart';
import '../../l10n/app_localizations.dart';
import '../widgets/app_box.dart';
import '../widgets/app_icon.dart';
import '../widgets/buttons.dart';

/// 03 Pilih Jenis Target. Mengembalikan jenis yang dipilih, atau null bila Batal.
Future<GoalType?> showChooseGoalTypeDialog(BuildContext context) {
  return showDialog<GoalType>(
    context: context,
    builder: (dialogContext) {
      final l10n = AppLocalizations.of(dialogContext)!;
      return Dialog(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.chooseGoalType,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                _TypeOption(
                  type: GoalType.ordinary,
                  title: l10n.goalTypeOrdinary,
                  description: l10n.goalTypeOrdinaryDesc,
                  icon: AppIcons.typeOrdinary,
                  color: AppColors.yellow,
                ),
                const SizedBox(height: 10),
                _TypeOption(
                  type: GoalType.recurring,
                  title: l10n.goalTypeRecurring,
                  description: l10n.goalTypeRecurringDesc,
                  icon: AppIcons.typeRecurring,
                  color: AppColors.calendarTile,
                ),
                const SizedBox(height: 14),
                SmallBoxButton(
                  label: l10n.cancel,
                  onPressed: () => Navigator.pop(dialogContext),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _TypeOption extends StatelessWidget {
  const _TypeOption({
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  final GoalType type;
  final String title;
  final String description;
  final String icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppBox(
      onTap: () => Navigator.pop(context, type),
      padding: const EdgeInsets.fromLTRB(12, 14, 8, 14),
      child: Row(
        children: [
          IconTile(icon: icon, color: color, size: 34, iconSize: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(description,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.muted,
                    )),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, size: 20),
        ],
      ),
    );
  }
}
