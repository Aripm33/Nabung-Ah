import 'package:flutter/material.dart';

/// Palet warna dari Wireframe Nabung (Dokumen Perencanaan 8.1).
/// Widget TIDAK boleh menulis kode warna langsung; ambil dari sini atau dari Theme.
class AppColors {
  AppColors._();

  static const Color yellow = Color(0xFFFFBD12); // aksen, ilustrasi
  static const Color blue = Color(0xFF1947E5); // tombol utama
  static const Color pink = Color(0xFFFF2D55); // label Berkala
  static const Color teal = Color(0xFF00C3D0);
  static const Color salmon = Color(0xFFFF9692);
  static const Color progress = Color(0xFF00C6AE); // progress bar
  static const Color collected = Color(0xFF34C759); // Terkumpul, setoran
  static const Color remaining = Color(0xFFFF383C); // Kurang, penarikan

  static const Color background = Colors.white;
  static const Color text = Colors.black;

  /// Lima pilihan warna latar target, urut seperti di formulir wireframe.
  static const List<Color> goalColors = [teal, pink, yellow, blue, salmon];
}
