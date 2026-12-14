import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../widgets/under_construction.dart';

/// 07 Detail Target Biasa dan 08 Detail Target Berkala.
/// Pemilik: Anggota 2, dikerjakan Rabu.
///
/// TODO: foto/warna, judul, saldo, "Dibuat", progress dan persen, Terkumpul
/// (hijau) dan Kurang (merah), "+ Tambah Tabungan", Riwayat singkat dengan
/// "Lihat semua". Berkala: label Berkala, estimasi, atau pesan selamat dan
/// "Tercapai N satuan" bila Selesai. Ikon edit membuka Edit Target, menu ☰
/// berisi Arsipkan (tanpa konfirmasi).
class GoalDetailScreen extends StatelessWidget {
  const GoalDetailScreen({super.key, required this.goalId});

  final int goalId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.goalDetailTitle)),
      body: const UnderConstruction(),
    );
  }
}
