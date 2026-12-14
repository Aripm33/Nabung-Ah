import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/currency.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/goal.dart';
import '../../../data/photo_storage.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/goal_provider.dart';
import '../../../providers/settings_provider.dart';
import '../../l10n_helpers.dart';
import '../../widgets/app_box.dart';
import '../../widgets/buttons.dart';
import '../../widgets/form_fields.dart';

/// Argumen untuk Form Target. [goal] diisi saat dipakai sebagai Edit Target.
class GoalFormArgs {
  const GoalFormArgs({required this.type, this.goal});

  final GoalType type;
  final Goal? goal;

  bool get isEdit => goal != null;
}

/// 04 Form Nabung Biasa, 05 Form Nabung Berkala, dan Edit Target.
class GoalFormScreen extends StatefulWidget {
  const GoalFormScreen({super.key, required this.args});

  final GoalFormArgs args;

  @override
  State<GoalFormScreen> createState() => _GoalFormScreenState();
}

class _GoalFormScreenState extends State<GoalFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _targetController = TextEditingController();
  final _initialController = TextEditingController();
  final _recurringController = TextEditingController();

  bool _initialized = false;
  bool _saving = false;
  late int _colorValue;
  String? _photoPath;
  late DateTime _startDate;
  late CurrencyCode _currency;
  Frequency _frequency = Frequency.daily;
  bool _reminderEnabled = false;
  String _reminderTime = AppConstants.defaultReminderTime;

  GoalFormArgs get _args => widget.args;
  bool get _isRecurring => _args.type == GoalType.recurring;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final locale = localeOf(context);
    final goal = _args.goal;
    if (goal == null) {
      _colorValue = AppColors.goalColors.first.toARGB32();
      _startDate = DateUtils.dateOnly(DateTime.now());
      _currency = context.read<SettingsProvider>().settings.defaultCurrency;
      return;
    }
    _nameController.text = goal.name;
    _colorValue = goal.colorValue;
    _photoPath = goal.photoPath;
    _startDate = goal.startDate;
    _currency = goal.currency;
    _targetController.text = Formatters.plainAmount(goal.targetAmount, _currency, locale);
    _frequency = goal.frequency ?? Frequency.daily;
    final recurring = goal.recurringAmount;
    if (recurring != null) {
      _recurringController.text = Formatters.plainAmount(recurring, _currency, locale);
    }
    _reminderEnabled = goal.reminderEnabled;
    _reminderTime = goal.reminderTime;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    _initialController.dispose();
    _recurringController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = localeOf(context);

    return Scaffold(
      appBar: AppBar(leading: const AppBackButton()),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          children: [
            Text(
              _args.isEdit ? l10n.editGoalTitle : l10n.createGoalTitle,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            _PhotoBox(
              photoPath: _photoPath,
              label: _photoPath == null ? l10n.addPhoto : l10n.changePhoto,
              onTap: _pickPhoto,
            ),
            FieldLabel(l10n.colorLabel),
            _ColorPicker(
              selected: _colorValue,
              onChanged: (value) => setState(() => _colorValue = value),
            ),
            FieldLabel(l10n.titleLabel),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.sentences,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l10n.titleRequired : null,
            ),
            const SizedBox(height: 12),
            PickerTile(
              label: l10n.startDateLabel,
              value: Formatters.date(_startDate, locale),
              onTap: _args.isEdit ? null : _pickStartDate,
            ),
            FieldLabel(l10n.targetLabel),
            AmountField(
              controller: _targetController,
              currency: _currency,
              onCurrencyTap: _args.isEdit ? null : _pickCurrency,
              validator: (v) => _positive(v, locale) ? null : l10n.amountMustBePositive,
            ),
            if (_args.isEdit)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  l10n.currencyLocked,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
              ),
            if (_isRecurring) ..._recurringFields(l10n, locale),
            if (!_args.isEdit) ...[
              FieldLabel(l10n.initialSavingLabel),
              AmountField(controller: _initialController, currency: _currency),
            ],
            const SizedBox(height: 24),
            PrimaryButton(label: l10n.save, onPressed: _saving ? null : _save),
          ],
        ),
      ),
    );
  }

  List<Widget> _recurringFields(AppLocalizations l10n, String locale) {
    return [
      FieldLabel(l10n.scheduleLabel),
      DropdownButtonFormField<Frequency>(
        initialValue: _frequency,
        items: [
          for (final f in Frequency.values)
            DropdownMenuItem(value: f, child: Text(l10n.frequencyLabel(f))),
        ],
        onChanged: (f) => setState(() => _frequency = f ?? _frequency),
      ),
      FieldLabel(l10n.recurringAmountLabel),
      AmountField(
        controller: _recurringController,
        currency: _currency,
        validator: (v) => _positive(v, locale) ? null : l10n.amountMustBePositive,
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.notificationLabel,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                Text(
                  l10n.notificationHint,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
          Switch(
            value: _reminderEnabled,
            // TODO(Anggota 1, Kamis): saat diaktifkan pertama kali, minta izin
            // notifikasi lewat ReminderService.requestPermission().
            onChanged: (v) => setState(() => _reminderEnabled = v),
          ),
        ],
      ),
      if (_reminderEnabled) ...[
        const SizedBox(height: 8),
        PickerTile(
          label: l10n.reminderTimeLabel,
          value: _reminderTime,
          icon: Icons.schedule,
          onTap: _pickReminderTime,
        ),
      ],
    ];
  }

  bool _positive(String? text, String locale) {
    final value = Formatters.parseAmount(text ?? '', _currency, locale);
    return value != null && value > 0;
  }

  Future<void> _pickPhoto() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (file == null) return;
    final saved = await PhotoStorage.save(file.path);
    if (!mounted) return;
    setState(() => _photoPath = saved);
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _startDate = picked);
  }

  Future<void> _pickReminderTime() async {
    final parts = _reminderTime.split(':');
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1])),
    );
    if (picked == null) return;
    String two(int n) => n.toString().padLeft(2, '0');
    setState(() => _reminderTime = '${two(picked.hour)}:${two(picked.minute)}');
  }

  Future<void> _pickCurrency() async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await showModalBottomSheet<CurrencyCode>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(l10n.chooseCurrency,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
            ),
            for (final c in CurrencyCode.values)
              ListTile(
                leading: Text(c.symbol, style: Theme.of(ctx).textTheme.titleMedium),
                title: Text(c.code),
                trailing: c == _currency ? const Icon(Icons.check) : null,
                onTap: () => Navigator.pop(ctx, c),
              ),
          ],
        ),
      ),
    );
    if (picked == null || picked == _currency) return;
    setState(() {
      _currency = picked;
      _targetController.clear();
      _initialController.clear();
      _recurringController.clear();
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = AppLocalizations.of(context)!;
    final locale = localeOf(context);
    final provider = context.read<GoalProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final target = Formatters.parseAmount(_targetController.text, _currency, locale)!;
    final recurring = _isRecurring
        ? Formatters.parseAmount(_recurringController.text, _currency, locale)
        : null;
    final initial =
        Formatters.parseAmount(_initialController.text, _currency, locale) ?? 0;

    setState(() => _saving = true);
    try {
      final existing = _args.goal;
      if (existing == null) {
        final now = DateTime.now();
        await provider.createGoal(
          Goal(
            name: _nameController.text.trim(),
            type: _args.type,
            targetAmount: target,
            currency: _currency,
            startDate: _startDate,
            frequency: _isRecurring ? _frequency : null,
            recurringAmount: recurring,
            reminderEnabled: _isRecurring && _reminderEnabled,
            reminderTime: _reminderTime,
            photoPath: _photoPath,
            colorValue: _colorValue,
            createdAt: now,
            updatedAt: now,
          ),
          initial,
        );
      } else {
        await provider.updateGoal(existing.copyWith(
          name: _nameController.text.trim(),
          targetAmount: target,
          frequency: _isRecurring ? _frequency : null,
          recurringAmount: recurring,
          reminderEnabled: _isRecurring && _reminderEnabled,
          reminderTime: _reminderTime,
          photoPath: _photoPath,
          clearPhoto: _photoPath == null,
          colorValue: _colorValue,
        ));
      }
      navigator.pop();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.genericError)));
      if (mounted) setState(() => _saving = false);
    }
  }
}

class _PhotoBox extends StatelessWidget {
  const _PhotoBox({required this.photoPath, required this.label, required this.onTap});

  final String? photoPath;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final path = photoPath;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 160,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.track, width: 2),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (path != null && File(path).existsSync())
              Image.file(File(path), fit: BoxFit.cover),
            Align(
              alignment: path == null ? Alignment.center : Alignment.bottomCenter,
              child: Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.background.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  label,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.muted),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorPicker extends StatelessWidget {
  const _ColorPicker({required this.selected, required this.onChanged});

  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final color in AppColors.goalColors)
          GestureDetector(
            onTap: () => onChanged(color.toARGB32()),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.text,
                  width: color.toARGB32() == selected ? 3.5 : 1.5,
                ),
              ),
              child: color.toARGB32() == selected
                  ? const Icon(Icons.check, color: AppColors.background, size: 20)
                  : null,
            ),
          ),
      ],
    );
  }
}
