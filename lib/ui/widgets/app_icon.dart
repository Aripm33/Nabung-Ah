import 'package:flutter/material.dart';

/// Nama file ikon dari Figma di assets/images (PNG 3x, latar transparan).
class AppIcons {
  AppIcons._();

  static const String menu = 'ic_menu';
  static const String add = 'ic_add';
  static const String edit = 'ic_edit';
  static const String back = 'ic_back';
  static const String calendar = 'ic_calendar';
  static const String typeOrdinary = 'ic_type_ordinary';
  static const String typeRecurring = 'ic_calendar';
  static const String archive = 'ic_archive';
  static const String remove = 'ic_remove';
  static const String navOngoing = 'ic_nav_ongoing';
  static const String navCompleted = 'ic_nav_completed';
  static const String navInactiveOngoing = 'ic_nav_inactive_ongoing';
  static const String navInactiveCompleted = 'ic_nav_inactive_completed';
  static const String goalDefault = 'goal_default';
}

/// Menampilkan satu ikon PNG dari assets/images.
class AppIcon extends StatelessWidget {
  const AppIcon(this.name, {super.key, this.size = 24});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/$name.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
    );
  }
}

/// Tombol yang berisi ikon PNG (kembali, menu, edit, tambah, hapus).
class AssetIconButton extends StatelessWidget {
  const AssetIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.size = 32,
  });

  final String icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    final button = InkResponse(
      onTap: onPressed,
      radius: size * 0.75,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: AppIcon(icon, size: size),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}

/// Tombol bulat bergaris hitam dengan bayangan, berisi ikon PNG
/// (tombol tambah di Beranda, edit dan menu di Detail).
class CircleAssetButton extends StatelessWidget {
  const CircleAssetButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.diameter = 40,
    this.iconSize = 20,
  });

  final String icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final double diameter;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final button = Container(
      width: diameter,
      height: diameter,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.fromBorderSide(BorderSide(color: Color(0xFF18191F), width: 1.5)),
        boxShadow: [BoxShadow(color: Color(0xFF18191F), offset: Offset(0, 2.5))],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Center(child: AppIcon(icon, size: iconSize)),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}

/// Ikon PNG di dalam kotak berwarna bergaris (pilih tipe, kalender, arsip, hapus).
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 40,
    this.iconSize = 22,
    this.bordered = true,
  });

  final String icon;
  final Color color;
  final double size;
  final double iconSize;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(size * 0.22),
        border: bordered
            ? Border.all(color: const Color(0xFF18191F), width: 1.2)
            : null,
      ),
      child: Center(child: AppIcon(icon, size: iconSize)),
    );
  }
}
