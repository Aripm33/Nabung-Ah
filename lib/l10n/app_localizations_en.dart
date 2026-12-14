// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Nabung AH';

  @override
  String get tabOngoing => 'Ongoing';

  @override
  String get tabCompleted => 'Completed';

  @override
  String ongoingCount(int count) {
    return '$count goals in progress';
  }

  @override
  String completedCount(int count) {
    return '$count goals reached';
  }

  @override
  String get emptyOngoingTitle => 'No active goals yet';

  @override
  String get emptyOngoingSubtitle => 'Create a goal to start saving.';

  @override
  String get emptyCompletedTitle => 'No goals reached yet';

  @override
  String get emptyCompletedSubtitle =>
      'Goals you have reached will appear here.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get addGoal => 'Add goal';

  @override
  String get chooseGoalType => 'Choose a savings type:';

  @override
  String get goalTypeOrdinary => 'Regular Saving';

  @override
  String get goalTypeOrdinaryDesc => 'Set a goal and record deposits any time.';

  @override
  String get goalTypeRecurring => 'Scheduled Saving';

  @override
  String get goalTypeRecurringDesc => 'Set a saving schedule that suits you.';

  @override
  String get recurringLabel => 'Scheduled';

  @override
  String percentReached(int percent) {
    return '$percent% reached';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get createGoalTitle => 'New Goal';

  @override
  String get editGoalTitle => 'Edit Goal';

  @override
  String get goalDetailTitle => 'Goal Details';

  @override
  String get historyTitle => 'History';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get archiveTitle => 'Archive';

  @override
  String get viewArchive => 'View your archived goals';

  @override
  String get insufficientBalance => 'Insufficient balance for this withdrawal.';

  @override
  String get loadError => 'Failed to load data.';

  @override
  String get underConstruction => 'This screen is under construction.';
}
