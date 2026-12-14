import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../data/models/currency.dart';
import '../l10n_helpers.dart';
import 'app_icon.dart';

/// Kolom nominal dengan awalan mata uang yang bisa diketuk (FR-03).
class AmountField extends StatelessWidget {
  const AmountField({
    super.key,
    required this.controller,
    required this.currency,
    this.hint,
    this.onCurrencyTap,
    this.validator,
  });

  final TextEditingController controller;
  final CurrencyCode currency;
  final String? hint;

  /// Null = mata uang terkunci.
  final VoidCallback? onCurrencyTap;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final locale = localeOf(context);
    final textTheme = Theme.of(context).textTheme;
    final prefix = InkWell(
      onTap: onCurrencyTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.only(left: 14, right: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              currency.symbol,
              style: textTheme.titleMedium?.copyWith(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: amountInputFormatters(currency, locale),
      style: textTheme.titleMedium,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: prefix,
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      ),
    );
  }
}

/// Baris pilihan dengan ikon kalender atau jam (Tanggal mulai, Tanggal, Jam).
class PickerTile extends StatelessWidget {
  const PickerTile({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.icon,
  });

  final String label;
  final String value;
  final VoidCallback? onTap;

  /// Null = ikon kalender dari Figma. Isi untuk ikon lain (misalnya jam).
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.text, width: 1.2),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                if (icon == null)
                  const IconTile(
                    icon: AppIcons.calendar,
                    color: AppColors.calendarTile,
                    size: 32,
                    iconSize: 20,
                  )
                else
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.calendarTile,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: AppColors.text, width: 1.2),
                    ),
                    child: Icon(icon, size: 18, color: AppColors.background),
                  ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: label),
                        const TextSpan(text: '   '),
                        TextSpan(text: value),
                      ],
                    ),
                    style: const TextStyle(fontSize: 14, color: AppColors.muted),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (onTap != null)
                  const Icon(Icons.expand_more, color: AppColors.blue),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Saklar dua pilihan (Setor / Tarik).
class TwoOptionToggle extends StatelessWidget {
  const TwoOptionToggle({
    super.key,
    required this.leftLabel,
    required this.rightLabel,
    required this.leftSelected,
    required this.onChanged,
    this.leftEnabled = true,
  });

  final String leftLabel;
  final String rightLabel;
  final bool leftSelected;
  final bool leftEnabled;

  /// true = kiri dipilih.
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget option(String label, bool selected, bool enabled, bool left) {
      return Expanded(
        child: Opacity(
          opacity: enabled ? 1 : 0.4,
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: enabled ? () => onChanged(left) : null,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? AppColors.progress : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: selected ? AppColors.background : AppColors.text,
                    ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.text, width: 1.5),
        boxShadow: const [BoxShadow(color: AppColors.text, offset: Offset(0, 2))],
        color: AppColors.background,
      ),
      child: Row(
        children: [
          option(leftLabel, leftSelected, leftEnabled, true),
          option(rightLabel, !leftSelected, true, false),
        ],
      ),
    );
  }
}

/// Dialog konfirmasi sederhana. Mengembalikan true bila dikonfirmasi.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  required String cancelLabel,
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: destructive ? AppColors.remaining : AppColors.blue,
          ),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Pilihan yang terbuka di tempat (Negara, Mata Uang) seperti desain Figma:
/// tertutup berbentuk kapsul, terbuka menjadi daftar dengan pilihan aktif
/// disorot abu-abu.
class InlineSelect<T> extends StatefulWidget {
  const InlineSelect({
    super.key,
    required this.value,
    required this.items,
    required this.labelOf,
    required this.onChanged,
    this.width = 220,
    this.centerLabel = true,
  });

  final T value;
  final List<T> items;
  final String Function(T item) labelOf;
  final ValueChanged<T> onChanged;
  final double width;
  final bool centerLabel;

  @override
  State<InlineSelect<T>> createState() => _InlineSelectState<T>();
}

class _InlineSelectState<T> extends State<InlineSelect<T>> {
  bool _open = false;

  static const _text = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.muted,
  );

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 180),
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: widget.width,
        child: _open ? _list() : _closed(),
      ),
    );
  }

  Widget _closed() {
    return Material(
      color: AppColors.background,
      shape: const StadiumBorder(side: BorderSide(color: AppColors.text, width: 2)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => setState(() => _open = true),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 10, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.labelOf(widget.value),
                  style: _text,
                  textAlign: widget.centerLabel ? TextAlign.center : TextAlign.start,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down, color: AppColors.text, size: 22),
            ],
          ),
        ),
      ),
    );
  }

  Widget _list() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.text, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final item in widget.items)
            Material(
              color: item == widget.value ? AppColors.panel : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              child: InkWell(
                borderRadius: BorderRadius.circular(6),
                onTap: () {
                  setState(() => _open = false);
                  if (item != widget.value) widget.onChanged(item);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 5),
                  child: Text(widget.labelOf(item), style: _text),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
