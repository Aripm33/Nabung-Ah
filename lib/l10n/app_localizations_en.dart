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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count goals in progress',
      one: '1 goal in progress',
    );
    return '$_temp0';
  }

  @override
  String completedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count goals reached',
      one: '1 goal reached',
    );
    return '$_temp0';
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
  String collectedValue(String amount) {
    return 'Saved: $amount';
  }

  @override
  String targetValue(String amount) {
    return 'Target: $amount';
  }

  @override
  String percentReached(int percent) {
    return '$percent% reached';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get genericError => 'Something went wrong. Please try again.';

  @override
  String get loadError => 'Failed to load data.';

  @override
  String get createGoalTitle => 'New Goal';

  @override
  String get editGoalTitle => 'Edit Goal';

  @override
  String get addPhoto => '+Add Photo (optional)';

  @override
  String get changePhoto => 'Tap to change photo';

  @override
  String get colorLabel => 'Background colour';

  @override
  String get titleLabel => 'Title';

  @override
  String get titleRequired => 'Title is required.';

  @override
  String get startDateLabel => 'Start date (optional)';

  @override
  String get targetLabel => 'Target';

  @override
  String get amountMustBePositive => 'Amount must be greater than 0.';

  @override
  String get initialSavingLabel => 'Initial Savings (optional)';

  @override
  String get scheduleLabel => 'Schedule';

  @override
  String get freqDaily => 'Daily';

  @override
  String get freqWeekly => 'Weekly';

  @override
  String get freqMonthly => 'Monthly';

  @override
  String get recurringAmountLabel => 'Scheduled deposit amount';

  @override
  String get notificationLabel => 'Notifications';

  @override
  String get notificationHint => 'Enable notifications in your phone settings';

  @override
  String get reminderTimeLabel => 'Reminder time';

  @override
  String get currencyLocked =>
      'The currency cannot be changed after the goal is created.';

  @override
  String get chooseCurrency => 'Choose currency';

  @override
  String get goalDetailTitle => 'Goal Details';

  @override
  String get editTarget => 'Edit goal';

  @override
  String get moreActions => 'More actions';

  @override
  String get archiveAction => 'Archive';

  @override
  String get goalArchived => 'Goal moved to Archive.';

  @override
  String get createdLabel => 'Created';

  @override
  String get estimateLabel => 'Estimate';

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String durationWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String durationMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String get periodDay => 'day';

  @override
  String get periodWeek => 'week';

  @override
  String get periodMonth => 'month';

  @override
  String estimateLeft(String duration) {
    return '$duration until reached';
  }

  @override
  String recurringInfo(String amount, String period, String duration) {
    return 'Saving $amount per $period, you will reach your goal in $duration';
  }

  @override
  String get congratulations =>
      'Congratulations, you reached your savings goal!';

  @override
  String achievedIn(String duration) {
    return 'Reached in $duration';
  }

  @override
  String get collectedLabel => 'Saved';

  @override
  String get remainingLabel => 'Remaining';

  @override
  String get addSavingButton => '+ Add Savings';

  @override
  String get historyTitle => 'History';

  @override
  String get seeAll => 'See all';

  @override
  String get noTransactions => 'No transactions yet.';

  @override
  String get editTransactionTooltip => 'Edit transaction';

  @override
  String get addSavingTitle => 'Add Savings';

  @override
  String get deposit => 'Deposit';

  @override
  String get withdraw => 'Withdraw';

  @override
  String get amountLabel => 'Amount';

  @override
  String get dateLabel => 'Date';

  @override
  String get noteLabel => 'Note (optional)';

  @override
  String get depositDisabled => 'This goal is reached. You can only withdraw.';

  @override
  String get insufficientBalance => 'Insufficient balance for this withdrawal.';

  @override
  String get editTransactionTitle => 'Edit Transaction';

  @override
  String get deleteTransactionTitle => 'Delete transaction?';

  @override
  String get deleteTransactionMessage =>
      'This transaction will be deleted and the balance recalculated.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get countryLabel => 'Country';

  @override
  String get countryHelp =>
      'Your country sets the app language and default currency.';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get currencyHelp =>
      'Changing the country also changes the default currency. You can still adjust it here. Existing goals are not changed.';

  @override
  String get viewArchive => 'View your archived goals';

  @override
  String get archiveTitle => 'Archive';

  @override
  String get archiveEmpty => 'No archived goals yet.';

  @override
  String get restoreTitle => 'Restore this goal to your active list?';

  @override
  String get restore => 'Restore';

  @override
  String get goalRestored => 'Goal restored.';

  @override
  String get deletePermanentTooltip => 'Delete permanently';

  @override
  String get deletePermanentTitle => 'Delete permanently?';

  @override
  String deletePermanentMessage(String name) {
    return '\"$name\" and all of its history will be deleted and cannot be recovered.';
  }

  @override
  String get goalDeleted => 'Goal deleted permanently.';

  @override
  String get achievedLabel => 'Reached';

  @override
  String get goalMenuTitle => 'Choose an action';

  @override
  String get archiveOptionDesc => 'Move this goal to the archive';

  @override
  String get deleteOption => 'Delete';

  @override
  String get deleteOptionDesc => 'Delete this goal and all its transactions';

  @override
  String get reminderTitle => 'Time to save!';

  @override
  String reminderBody(String name, String amount) {
    return 'Put aside $amount for $name today.';
  }

  @override
  String get editMakesBalanceNegative =>
      'This change would make the balance negative on some date. Check the amount or date.';
}
