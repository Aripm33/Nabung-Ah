import 'package:flutter/material.dart';

import 'app_icon.dart';

/// Ilustrasi tampilan kosong (dari wireframe).
enum EmptyArt { ongoing, completed, none }

/// Tampilan kosong Beranda dan Arsip (FR-01).
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    this.subtitle,
    this.art = EmptyArt.ongoing,
  });

  final String title;
  final String? subtitle;
  final EmptyArt art;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _art(),
            const SizedBox(height: 32),
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _art() {
    switch (art) {
      case EmptyArt.ongoing:
        return Image.asset('assets/images/empty_ongoing.png', width: 230);
      case EmptyArt.completed:
        return Image.asset('assets/images/empty_completed.png', width: 230);
      case EmptyArt.none:
        return const AppIcon(AppIcons.archive, size: 96);
    }
  }
}
