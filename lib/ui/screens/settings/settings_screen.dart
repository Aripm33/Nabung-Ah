import 'package:flutter/material.dart';

import '../../../core/routes/app_routes.dart';
import '../../../l10n/app_localizations.dart';

/// 12 Pengaturan. Pemilik: Anggota 2, dikerjakan Kamis.
///
/// TODO: pilihan Negara (kelima negara tampil), pilihan Mata Uang
/// (Rp, £, €, RM), teks bantuan bahwa negara memengaruhi bahasa dan mata
/// uang default. Simpan lewat SettingsProvider.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.archive),
            child: Text(l10n.viewArchive),
          ),
        ],
      ),
    );
  }
}
