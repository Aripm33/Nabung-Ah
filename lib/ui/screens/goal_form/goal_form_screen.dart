import 'package:flutter/material.dart';

import '../../../data/models/enums.dart';
import '../../../data/models/goal.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/under_construction.dart';

/// Argumen untuk Form Target. [goal] diisi saat dipakai sebagai Edit Target.
class GoalFormArgs {
  const GoalFormArgs({required this.type, this.goal});

  final GoalType type;
  final Goal? goal;

  bool get isEdit => goal != null;
}

/// 04 Form Nabung Biasa, 05 Form Nabung Berkala, dan Edit Target.
/// Pemilik: Anggota 2, dikerjakan Selasa (Edit Target: Kamis).
///
/// TODO: foto (image_picker), 5 warna latar (AppColors.goalColors), judul,
/// tanggal mulai (showDatePicker locale id), target, mata uang (default dari
/// Pengaturan, terkunci saat edit), tabungan awal. Khusus berkala: jadwal,
/// nominal setoran berkala, saklar notifikasi, jam pengingat (bawaan 08:00).
class GoalFormScreen extends StatelessWidget {
  const GoalFormScreen({super.key, required this.args});

  final GoalFormArgs args;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(args.isEdit ? l10n.editGoalTitle : l10n.createGoalTitle),
      ),
      body: const UnderConstruction(),
    );
  }
}
