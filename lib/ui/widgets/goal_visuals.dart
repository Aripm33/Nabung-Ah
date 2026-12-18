import 'dart:io';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/goal.dart';
import '../../l10n/app_localizations.dart';
import 'app_icon.dart';

/// Foto target, atau warna latar dengan ikon gambar bila tanpa foto.
class GoalImage extends StatelessWidget {
  const GoalImage({
    super.key,
    required this.goal,
    this.width = 72,
    this.height = 88,
    this.iconSize = 32,
    this.radius = 12,
    this.centerArt = false,
  });

  final Goal goal;
  final double width;
  final double height;
  final double iconSize;
  final double radius;

  /// Ilustrasi di tengah (Detail Target). Default menempel kanan (kartu).
  final bool centerArt;

  @override
  Widget build(BuildContext context) {
    final path = goal.photoPath;
    final hasPhoto = path != null && File(path).existsSync();
    return Container(
      width: width,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Color(goal.colorValue),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.text, width: 2),
      ),
      child: hasPhoto
          ? Image.file(File(path), fit: BoxFit.cover)
          : centerArt
              ? Center(
                  child: FractionallySizedBox(
                    heightFactor: 0.6,
                    child: Image.asset(
                      'assets/images/${AppIcons.goalDefault}.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                )
              : LayoutBuilder(
                  // Ilustrasi menempel ke tepi kanan supaya tangan menyentuh garis kartu.
                  builder: (context, box) => Padding(
                    padding: EdgeInsets.only(
                      left: box.maxWidth * 0.12,
                      top: box.maxHeight * 0.14,
                      bottom: box.maxHeight * 0.08,
                    ),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Image.asset(
                        'assets/images/${AppIcons.goalDefault}.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.topRight,
                      ),
                    ),
                  ),
                ),
    );
  }
}

/// Label merah muda "Berkala".
class RecurringPill extends StatelessWidget {
  const RecurringPill({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.salmon,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        AppLocalizations.of(context)!.recurringLabel,
        style: const TextStyle(
          fontSize: 10,
          color: AppColors.background,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Progress bar bergaris seperti di wireframe.
class ProgressLine extends StatelessWidget {
  const ProgressLine({
    super.key,
    required this.value,
    this.height = 10,
    this.bordered = true,
  });

  /// 0.0 sampai 1.0.
  final double value;
  final double height;

  /// Garis tepi hitam, supaya bar 0% tetap terlihat.
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: bordered ? AppColors.background : AppColors.track,
        borderRadius: BorderRadius.circular(height),
        border: bordered ? Border.all(color: AppColors.text) : null,
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: value.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.progress,
            borderRadius: BorderRadius.circular(height),
          ),
        ),
      ),
    );
  }
}