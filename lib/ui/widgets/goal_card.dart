import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../data/models/goal.dart';
import '../../l10n/app_localizations.dart';

/// Kartu target di Beranda. Pemilik: Anggota 2.
///
/// TODO(Anggota 2, Selasa): foto atau warna latar, Terkumpul, Target,
/// progress bar, "N% tercapai". Angka diambil dari GoalCalculator, bukan
/// dihitung di widget ini.
class GoalCard extends StatelessWidget {
  const GoalCard({super.key, required this.goal});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: Color(goal.colorValue)),
        title: Text(goal.name),
        trailing: goal.isRecurring ? Chip(label: Text(l10n.recurringLabel)) : null,
        onTap: () => Navigator.pushNamed(
          context,
          AppRoutes.goalDetail,
          arguments: goal.id,
        ),
      ),
    );
  }
}
