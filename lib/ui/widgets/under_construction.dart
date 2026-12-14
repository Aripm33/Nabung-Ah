import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Isi sementara untuk layar yang belum dikerjakan. Hapus setelah semua
/// layar selesai.
class UnderConstruction extends StatelessWidget {
  const UnderConstruction({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(AppLocalizations.of(context)!.underConstruction));
  }
}
