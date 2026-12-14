import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../widgets/under_construction.dart';

/// 11 Riwayat: seluruh transaksi target, terbaru di atas.
/// Pemilik: Anggota 2, dikerjakan Rabu.
///
/// TODO: tanda +/- dan nominal (penarikan warna berbeda), tanggal dan jam,
/// catatan, ikon edit per item.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, required this.goalId});

  final int goalId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.historyTitle)),
      body: const UnderConstruction(),
    );
  }
}
