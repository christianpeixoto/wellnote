// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get myProfile => 'My profile';

  @override
  String get language => 'Language';

  @override
  String get appLanguage => 'App language';

  @override
  String get useDeviceLanguage => 'Use device language';

  @override
  String languageChangeFailed(String error) {
    return 'Could not save language preference: $error';
  }

  @override
  String get overview => 'Overview';

  @override
  String get results => 'Lab results';

  @override
  String get trends => 'Trends';

  @override
  String get visitSummary => 'Visit summary';

  @override
  String get appGuide => 'Tabs & profiles';

  @override
  String get appGuideTitle => 'A quick tour';

  @override
  String get appGuideProfilesTitle => 'Profiles and overview';

  @override
  String get appGuideProfilesBody =>
      'Each profile keeps one person\'s records separate. Switch or add profiles using the profile name under the page title. Profiles are collections, not separate logins. Overview is a snapshot of the selected profile.';

  @override
  String get appGuideResultsTitle => 'Lab results';

  @override
  String get appGuideResultsBody =>
      'Search the selected profile\'s full list. Add a result or import a CSV here; imports go to the selected profile.';

  @override
  String get appGuideTrendsTitle => 'Trends';

  @override
  String get appGuideTrendsBody =>
      'Follow one numeric test over time. Only results with matching units are charted; charts don\'t interpret results.';

  @override
  String get appGuideVisitTitle => 'Visit summary';

  @override
  String get appGuideVisitBody =>
      'See this profile\'s results grouped by test, newest first. Copy the summary or export it as a PDF for an appointment.';

  @override
  String get appGuideSkip => 'Skip';

  @override
  String get appGuideNext => 'Next';

  @override
  String get appGuideDone => 'Done';

  @override
  String appGuideStep(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String appGuideSaveFailed(String error) {
    return 'Could not save the app guide preference: $error';
  }

  @override
  String get savedOnPhone => '· Saved on this phone';

  @override
  String get switchProfile => 'Switch profile';

  @override
  String get addProfile => 'Add a profile';

  @override
  String get profileName => 'Profile name';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get profileCreated => 'Profile created. Its records are separate.';

  @override
  String profileSwitchFailed(String error) {
    return 'Could not switch profile: $error';
  }

  @override
  String profileCreateFailed(String error) {
    return 'Could not create profile: $error';
  }

  @override
  String profileLoadFailed(String error) {
    return 'Saved profiles or results could not be opened: $error';
  }

  @override
  String get importCsv => 'Import CSV';

  @override
  String get importTitle => 'Import lab results?';

  @override
  String importReady(int count, String profile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# rows are ready',
      one: '# row is ready',
    );
    return '$_temp0 to import to $profile. Matching results already on this device will be skipped. The CSV stays on this phone.';
  }

  @override
  String get import => 'Import';

  @override
  String importSummary(int added, int duplicates) {
    String _temp0 = intl.Intl.pluralLogic(
      added,
      locale: localeName,
      other: '# results added',
      one: '# result added',
    );
    String _temp1 = intl.Intl.pluralLogic(
      duplicates,
      locale: localeName,
      other: '# matching rows skipped',
      one: '# matching row skipped',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String csvNotImported(String error) {
    return 'CSV not imported: $error';
  }

  @override
  String csvImportFailed(String error) {
    return 'CSV import failed: $error';
  }

  @override
  String get csvEmpty => 'The CSV file is empty.';

  @override
  String csvMissingColumn(String column) {
    return 'CSV is missing the \"$column\" column.';
  }

  @override
  String csvRowMissingFields(int row) {
    return 'Row $row needs a date, marker, and value.';
  }

  @override
  String csvRowInvalidDate(int row) {
    return 'Row $row has an invalid date. Use YYYY-MM-DD.';
  }

  @override
  String csvRowInvalidCalendarDate(int row) {
    return 'Row $row has an invalid calendar date.';
  }

  @override
  String get csvNoRows => 'No result rows were found in the CSV.';

  @override
  String get csvInvalidQuote => 'The CSV contains an invalid quote.';

  @override
  String get csvUnclosedQuote => 'The CSV contains an unclosed quoted field.';

  @override
  String csvInvalidQuoteFallback(String error) {
    return 'The CSV contains an invalid format: $error';
  }

  @override
  String get addResult => 'Add result';

  @override
  String get addLabResult => 'Add a lab result';

  @override
  String get testMarker => 'Test or marker *';

  @override
  String get testMarkerHint => 'e.g. HbA1c, glucose, LDL';

  @override
  String get value => 'Value *';

  @override
  String get valueHint => 'Enter it as printed';

  @override
  String get unit => 'Unit';

  @override
  String get testDate => 'Test date';

  @override
  String get labOrHospital => 'Lab or hospital';

  @override
  String get referenceRange => 'Reference range (as printed)';

  @override
  String get notes => 'Notes';

  @override
  String get saveResult => 'Save result';

  @override
  String get required => 'Required';

  @override
  String get resultSaved => 'Result saved on this phone.';

  @override
  String resultSaveFailed(String error) {
    return 'Could not save result: $error';
  }

  @override
  String clearProfileTitle(String profile) {
    return 'Clear $profile data?';
  }

  @override
  String clearProfileBody(String profile) {
    return 'This removes saved lab results for $profile from this phone. Other profiles are not changed. This cannot be undone.';
  }

  @override
  String get clearData => 'Clear data';

  @override
  String get profileDataCleared => 'This profile’s saved data was cleared.';

  @override
  String clearFailed(String error) {
    return 'Could not clear saved data: $error';
  }

  @override
  String get visitCopied => 'Visit summary copied to clipboard.';

  @override
  String get moreOptions => 'More options';

  @override
  String get privacyStorage => 'Privacy & storage';

  @override
  String get clearProfileData => 'Clear profile data';

  @override
  String get useDarkTheme => 'Use dark theme';

  @override
  String get useLightTheme => 'Use light theme';

  @override
  String themeChangeFailed(String error) {
    return 'Could not save theme preference: $error';
  }

  @override
  String get tryAgain => 'Try again';

  @override
  String get overviewHeadline => 'A clearer picture over time.';

  @override
  String get overviewIntro =>
      'Keep results together from different labs, and bring them to your next appointment.';

  @override
  String get resultsStat => 'Results';

  @override
  String get testTypes => 'Test types';

  @override
  String get latest => 'Latest';

  @override
  String get yourTrends => 'Your trends';

  @override
  String get numericResultsSameUnit => 'Numeric results · same unit';

  @override
  String get timelineStarts => 'Your timeline starts here';

  @override
  String get importOrAddTimeline =>
      'Import your CSV or add a result to see its history.';

  @override
  String get chartRecordedOnly =>
      'Chart shows recorded values only; it does not interpret them.';

  @override
  String get recentResults => 'Recent results';

  @override
  String get asEntered => 'As entered';

  @override
  String get noResultsYet => 'No results yet';

  @override
  String get resultsAppearHere =>
      'Your health results will appear here after import.';

  @override
  String get welcomeHeadline => 'Bring your records together';

  @override
  String get welcomeBody =>
      'Import this profile’s lab CSV from this phone. Its records stay separate from other profiles.';

  @override
  String get searchHint => 'Search tests, labs, or notes';

  @override
  String get clearSearch => 'Clear search';

  @override
  String resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# results',
      one: '# result',
    );
    return '$_temp0';
  }

  @override
  String get noResultsImported => 'No lab results imported';

  @override
  String get noMatches => 'No matches';

  @override
  String get useUpload => 'Use the upload button to import your CSV.';

  @override
  String get tryDifferentSearch => 'Try a different search term.';

  @override
  String get compareResults => 'Compare your recorded values over time.';

  @override
  String get noNumericResults => 'No numeric results to chart';

  @override
  String get noNumericResultsMessage =>
      'Import numeric lab results to view their timeline. Text values such as “Negative” remain in your results list.';

  @override
  String get testAndUnit => 'Test and unit';

  @override
  String numericResultsRange(int count, String start, String end) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# numeric results',
      one: '# numeric result',
    );
    return '$_temp0 · $start to $end';
  }

  @override
  String get trendDisclaimer =>
      'Values are shown as recorded. Different units are charted separately; this chart does not assess health or treatment progress.';

  @override
  String get visitIntro =>
      'Take a record of what you entered to your appointment.';

  @override
  String get healthVisitSummary => 'Health visit summary';

  @override
  String visitSummaryMeta(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# results',
      one: '# result',
    );
    return '$_temp0 · prepared $date';
  }

  @override
  String get copySummary => 'Copy summary';

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get pdfExportTitle => 'Export visit summary?';

  @override
  String pdfExportNotice(String profile) {
    return 'The PDF includes all results for $profile and may contain sensitive health information. After generating it, you can save, share, or print it. Anyone with access to the PDF may be able to view it.';
  }

  @override
  String get pdfExportContinue => 'Continue';

  @override
  String get pdfExportActionsTitle => 'What would you like to do with the PDF?';

  @override
  String get pdfSave => 'Save to device';

  @override
  String get pdfShare => 'Share PDF';

  @override
  String get pdfPrint => 'Print PDF';

  @override
  String get pdfSaved => 'PDF saved.';

  @override
  String pdfExportFailed(String error) {
    return 'Could not generate or open the PDF: $error';
  }

  @override
  String get notesColumn => 'Notes';

  @override
  String get noResultsToSummarize => 'No results to summarize';

  @override
  String get importOrAddSummary =>
      'Import your CSV or add results to prepare a visit summary.';

  @override
  String get summaryDisclaimer =>
      'Summary reflects information entered or imported into Wellnote. Check it against original reports and discuss results with your clinician.';

  @override
  String range(String value) {
    return 'Range: $value';
  }

  @override
  String get privacyCard =>
      'Records are encrypted on this phone and app access is protected by your device lock. Profiles do not have separate sign-ins.';

  @override
  String get privacyTitle => 'Privacy & storage';

  @override
  String get privacyDetails =>
      'Each profile’s lab results and names are encrypted on this phone. Wellnote has no account, server, or sync service. Opening the app requires your device authentication, but profiles do not have separate sign-ins. Android automatic backup is disabled. Encrypted backups require your recovery phrase. PDF exports and copied summaries are not protected by the app. These safeguards do not by themselves make Wellnote GDPR- or HIPAA-compliant.';

  @override
  String get close => 'Close';

  @override
  String get recoverySetupTitle => 'Save your recovery phrase';

  @override
  String get recoverySetupBody =>
      'This phrase can recover the encryption key if the device key is lost. To restore records on another device, you also need an encrypted backup. Write it down and keep it somewhere private and safe.';

  @override
  String get recoveryPhraseWarning =>
      'Anyone with this phrase and an encrypted backup can access your records. Do not share it or store it with the backup.';

  @override
  String get recoveryConfirmHint =>
      'Enter the 24 words to confirm you saved them';

  @override
  String get recoveryConfirmButton => 'Confirm phrase';

  @override
  String get recoveryEnterTitle => 'Restore access';

  @override
  String get recoveryRestoreBody =>
      'Your encrypted data is present, but its device key is unavailable. Enter the recovery phrase you saved when setting up Wellnote.';

  @override
  String get recoveryPhraseLabel => 'Recovery phrase';

  @override
  String get recoveryRestoreButton => 'Restore access';

  @override
  String get appLockedTitle => 'Wellnote is locked';

  @override
  String get appLockedBody =>
      'Authenticate with your device screen lock to open your health records.';

  @override
  String get unlockButton => 'Unlock';

  @override
  String get unlockReason => 'Unlock Wellnote to view health records';

  @override
  String get unlockFailed => 'Authentication was not completed.';

  @override
  String get securitySetupFailed =>
      'Wellnote could not securely open your records.';

  @override
  String get backupExportMenu => 'Create encrypted backup';

  @override
  String get backupRestoreMenu => 'Restore encrypted backup';

  @override
  String get backupExportTitle => 'Create an encrypted backup?';

  @override
  String get backupExportNotice =>
      'The backup contains all profiles and lab results, encrypted with your recovery phrase. Keep the backup file and phrase in separate safe places. Anyone who has both can access the records.';

  @override
  String get backupExportButton => 'Create backup';

  @override
  String get backupSaveTitle => 'Save encrypted backup';

  @override
  String get backupExportComplete => 'Encrypted backup saved.';

  @override
  String get backupRestoreTitle => 'Restore encrypted backup?';

  @override
  String get backupRestoreNotice =>
      'Records will be merged into this app. Existing profiles and results are kept; matching results are skipped. Enter the phrase used when that backup was created.';

  @override
  String get backupRestoreButton => 'Restore and merge';

  @override
  String backupRestoreComplete(int added, int duplicates) {
    return 'Backup merged: $added results added; $duplicates matching results skipped.';
  }

  @override
  String backupFailed(String error) {
    return 'Backup operation failed: $error';
  }

  @override
  String get summaryHeader => 'Wellnote — Health visit summary';

  @override
  String profileLabel(String profile) {
    return 'Profile: $profile';
  }

  @override
  String preparedDate(String date) {
    return 'Prepared $date';
  }

  @override
  String get valuesAsEntered =>
      'Values as entered; please verify against original reports.';

  @override
  String get dateColumn => 'Date';

  @override
  String get testColumn => 'Test';

  @override
  String get valueColumn => 'Value';

  @override
  String get unitColumn => 'Unit';

  @override
  String get labColumn => 'Lab';

  @override
  String get referenceColumn => 'Reference range';
}
