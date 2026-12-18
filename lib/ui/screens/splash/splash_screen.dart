import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

/// Splash statis: logo di tengah, lalu pindah ke Beranda.
/// Tanpa animasi dan tanpa paket tambahan (Dokumen Perencanaan 2).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String logoAsset = 'assets/images/logo_splash.png';
  static const Duration duration = Duration(milliseconds: 1500);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashScreen.duration, () {
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
  context,
  AppRoutes.home,
  (route) => false,
);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Muat gambar lebih awal supaya logo tidak berkedip.
    precacheImage(const AssetImage(SplashScreen.logoAsset), context);
  }

  @override
  void dispose() {
    _timer?.cancel(); // cegah navigasi setelah layar ditutup
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Image.asset(
          SplashScreen.logoAsset,
          width: width * 0.7,
          semanticLabel: AppLocalizations.of(context)!.appTitle,
        ),
      ),
    );
  }
}