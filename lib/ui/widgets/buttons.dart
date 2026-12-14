import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'app_box.dart';
import 'app_icon.dart';

/// Tombol utama biru (Simpan di formulir).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: AppBox(
        color: AppColors.blue,
        onTap: onPressed,
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Center(
          child: Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.background,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ),
    );
  }
}

/// Tombol putih bergaris (+ Tambah Tabungan, Lihat arsip).
class OutlineBoxButton extends StatelessWidget {
  const OutlineBoxButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return AppBox(
      onTap: onPressed,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        mainAxisAlignment:
            leading == null ? MainAxisAlignment.center : MainAxisAlignment.start,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 12)],
          Flexible(
            child: Text(
              label,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tombol kecil di dialog (Batal, Simpan, Aktifkan).
class SmallBoxButton extends StatelessWidget {
  const SmallBoxButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = AppColors.background,
    this.textColor = AppColors.text,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 96, minHeight: 40),
        child: AppBox(
        color: color,
        radius: 10,
        onTap: onPressed,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
        ),
      ),
    );
  }
}

/// Tombol ikon bulat bergaris (kembali, edit, menu).
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.background,
        border: Border.fromBorderSide(BorderSide(color: AppColors.text, width: 1.5)),
        boxShadow: [BoxShadow(color: AppColors.text, offset: Offset(0, 2))],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Icon(icon, size: 20, color: AppColors.text),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}


/// Tombol kembali bulat di kiri AppBar (gaya wireframe).
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AssetIconButton(
        icon: AppIcons.back,
        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
        onPressed: () => Navigator.maybePop(context),
      ),
    );
  }
}
