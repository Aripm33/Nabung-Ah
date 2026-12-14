import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Kotak bergaris hitam dengan bayangan tegas di bawah (gaya wireframe).
class AppBox extends StatelessWidget {
  const AppBox({
    super.key,
    required this.child,
    this.color = AppColors.background,
    this.radius = 12,
    this.padding = const EdgeInsets.all(12),
    this.shadow = true,
    this.onTap,
  });

  final Widget child;
  final Color color;
  final double radius;
  final EdgeInsetsGeometry padding;
  final bool shadow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
        border: Border.all(color: AppColors.text, width: 1.5),
        boxShadow: shadow
            ? const [BoxShadow(color: AppColors.text, offset: Offset(0, 3))]
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Panel abu-abu tanpa garis, dipakai di layar Detail.
class AppPanel extends StatelessWidget {
  const AppPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.panel,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

/// Label kecil abu-abu di atas kolom isian.
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: AppColors.muted, fontWeight: FontWeight.w500),
      ),
    );
  }
}
