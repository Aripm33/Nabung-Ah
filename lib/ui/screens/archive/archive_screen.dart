import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../widgets/under_construction.dart';

/// 13 Arsip. Pemilik: Anggota 2 (tampilan), Anggota 1 (logika). Kamis.
///
/// TODO: kartu target arsip; ketuk kartu membuka dialog "Kembalikan target
/// ke daftar aktif" (Batal/Aktifkan); hapus permanen dengan konfirmasi.
class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.archiveTitle)),
      body: const UnderConstruction(),
    );
  }
}
