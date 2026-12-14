import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../l10n/app_localizations.dart';
import '../../logic/goal_summary.dart';
import '../l10n_helpers.dart';
import 'goal_visuals.dart';

/// Kartu target di Beranda dan Arsip (wireframe 01, 02, 13).
/// Ukuran mengikuti lebar layar dengan perbandingan frame Figma (393 lebar),
/// supaya tata letaknya sama di HP kecil maupun besar.
class GoalCard extends StatelessWidget {
  const GoalCard({super.key, required this.summary, this.onTap});

  final GoalSummary summary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = localeOf(context);
    final goal = summary.goal;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Skala terhadap frame Figma 393 dp, dibatasi agar tidak berlebihan.
        final scale = (constraints.maxWidth / 393).clamp(0.85, 1.25);
        final imageWidth = 92.0 * scale;
        final imageHeight = 108.0 * scale;
        final small = TextStyle(
          fontSize: 12 * scale,
          fontWeight: FontWeight.w700,
          color: AppColors.muted,
          height: 1.3,
        );

        return InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.fromLTRB(24 * scale, 18 * scale, 32 * scale, 18 * scale),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GoalImage(
                  goal: goal,
                  width: imageWidth,
                  height: imageHeight,
                  iconSize: 44 * scale,
                ),
                SizedBox(width: 12 * scale),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        goal.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 26 * scale,
                          fontWeight: FontWeight.w700,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: 6 * scale),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.fromLTRB(
                            8 * scale, 6 * scale, 8 * scale, 8 * scale),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.text, width: 1.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.collectedValue(Formatters.money(
                                  summary.balance, goal.currency, locale)),
                              style: small,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              l10n.targetValue(Formatters.money(
                                  goal.targetAmount, goal.currency, locale)),
                              style: small,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 6 * scale),
                            ProgressLine(
                              value: summary.progress,
                              height: 9 * scale,
                              bordered: false,
                            ),
                            SizedBox(height: 8 * scale),
                            SizedBox(
                              height: 22 * scale,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      l10n.percentReached(summary.percent),
                                      style: TextStyle(
                                        fontSize: 15 * scale,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  if (goal.isRecurring) const RecurringPill(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
