import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/country.dart';
import '../../../data/models/currency.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/settings_provider.dart';
import '../../widgets/app_box.dart';
import '../../widgets/app_icon.dart';
import '../../widgets/buttons.dart';
import '../../widgets/form_fields.dart';

/// 12 Pengaturan: Negara, Mata Uang, dan pintu ke Arsip (desain Figma).
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const _heading = TextStyle(fontSize: 28, fontWeight: FontWeight.w800);
  static const _help = TextStyle(fontSize: 13, height: 1.45, color: AppColors.helpText);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settingsProvider = context.watch<SettingsProvider>();
    final settings = settingsProvider.settings;

    return Scaffold(
      appBar: AppBar(leading: const AppBackButton()),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(28, 24, 28, 32),
        children: [
          Text(l10n.countryLabel, style: _heading),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: InlineSelect<Country>(
              value: settings.country,
              items: Country.values,
              labelOf: (c) => c.label,
              onChanged: settingsProvider.setCountry,
            ),
          ),
          const SizedBox(height: 10),
          Text(l10n.countryHelp, style: _help),
          const SizedBox(height: 28),
          Text(l10n.currencyLabel, style: _heading),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: InlineSelect<CurrencyCode>(
              value: settings.defaultCurrency,
              items: CurrencyCode.values,
              labelOf: (c) => c.symbol,
              centerLabel: false,
              onChanged: settingsProvider.setDefaultCurrency,
            ),
          ),
          const SizedBox(height: 10),
          Text(l10n.currencyHelp, style: _help),
          const SizedBox(height: 28),
          Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 270),
              child: AppBox(
                radius: 16,
                padding: const EdgeInsets.all(18),
                onTap: () => Navigator.pushNamed(context, AppRoutes.archive),
                child: Row(
                  children: [
                    const IconTile(
                      icon: AppIcons.archive,
                      color: AppColors.archiveTile,
                      size: 54,
                      iconSize: 32,
                      bordered: false,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        l10n.viewArchive,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.4,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
