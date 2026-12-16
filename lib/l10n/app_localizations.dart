import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('es', 'ES'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('pt', 'PT'),
    Locale('zh'),
    Locale('zh', 'CN'),
  ];

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get myProfile;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @useDeviceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Use device language'**
  String get useDeviceLanguage;

  /// No description provided for @languageChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save language preference: {error}'**
  String languageChangeFailed(String error);

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'Lab results'**
  String get results;

  /// No description provided for @trends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get trends;

  /// No description provided for @visitSummary.
  ///
  /// In en, this message translates to:
  /// **'Visit summary'**
  String get visitSummary;

  /// No description provided for @appGuide.
  ///
  /// In en, this message translates to:
  /// **'Tabs & profiles'**
  String get appGuide;

  /// No description provided for @appGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'A quick tour'**
  String get appGuideTitle;

  /// No description provided for @appGuideProfilesTitle.
  ///
  /// In en, this message translates to:
  /// **'Profiles and overview'**
  String get appGuideProfilesTitle;

  /// No description provided for @appGuideProfilesBody.
  ///
  /// In en, this message translates to:
  /// **'Each profile keeps one person\'s records separate. Switch or add profiles using the profile name under the page title. Profiles are collections, not separate logins. Overview is a snapshot of the selected profile.'**
  String get appGuideProfilesBody;

  /// No description provided for @appGuideResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Lab results'**
  String get appGuideResultsTitle;

  /// No description provided for @appGuideResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Search the selected profile\'s full list. Add a result or import a CSV here; imports go to the selected profile.'**
  String get appGuideResultsBody;

  /// No description provided for @appGuideTrendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get appGuideTrendsTitle;

  /// No description provided for @appGuideTrendsBody.
  ///
  /// In en, this message translates to:
  /// **'Follow one numeric test over time. Only results with matching units are charted; charts don\'t interpret results.'**
  String get appGuideTrendsBody;

  /// No description provided for @appGuideVisitTitle.
  ///
  /// In en, this message translates to:
  /// **'Visit summary'**
  String get appGuideVisitTitle;

  /// No description provided for @appGuideVisitBody.
  ///
  /// In en, this message translates to:
  /// **'See this profile\'s results grouped by test, newest first. Copy the summary or export it as a PDF for an appointment.'**
  String get appGuideVisitBody;

  /// No description provided for @appGuideSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get appGuideSkip;

  /// No description provided for @appGuideNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get appGuideNext;

  /// No description provided for @appGuideDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get appGuideDone;

  /// No description provided for @appGuideStep.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String appGuideStep(int current, int total);

  /// No description provided for @appGuideSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the app guide preference: {error}'**
  String appGuideSaveFailed(String error);

  /// No description provided for @savedOnPhone.
  ///
  /// In en, this message translates to:
  /// **'· Saved on this phone'**
  String get savedOnPhone;

  /// No description provided for @switchProfile.
  ///
  /// In en, this message translates to:
  /// **'Switch profile'**
  String get switchProfile;

  /// No description provided for @addProfile.
  ///
  /// In en, this message translates to:
  /// **'Add a profile'**
  String get addProfile;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Profile name'**
  String get profileName;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @profileCreated.
  ///
  /// In en, this message translates to:
  /// **'Profile created. Its records are separate.'**
  String get profileCreated;

  /// No description provided for @profileSwitchFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not switch profile: {error}'**
  String profileSwitchFailed(String error);

  /// No description provided for @profileCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create profile: {error}'**
  String profileCreateFailed(String error);

  /// No description provided for @profileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Saved profiles or results could not be opened: {error}'**
  String profileLoadFailed(String error);

  /// No description provided for @importCsv.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get importCsv;

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Import lab results?'**
  String get importTitle;

  /// No description provided for @importReady.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{# row is ready} other{# rows are ready}} to import to {profile}. Matching results already on this device will be skipped. The CSV stays on this phone.'**
  String importReady(int count, String profile);

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @importSummary.
  ///
  /// In en, this message translates to:
  /// **'{added, plural, one{# result added} other{# results added}} · {duplicates, plural, one{# matching row skipped} other{# matching rows skipped}}'**
  String importSummary(int added, int duplicates);

  /// No description provided for @csvNotImported.
  ///
  /// In en, this message translates to:
  /// **'CSV not imported: {error}'**
  String csvNotImported(String error);

  /// No description provided for @csvImportFailed.
  ///
  /// In en, this message translates to:
  /// **'CSV import failed: {error}'**
  String csvImportFailed(String error);

  /// No description provided for @csvEmpty.
  ///
  /// In en, this message translates to:
  /// **'The CSV file is empty.'**
  String get csvEmpty;

  /// No description provided for @csvMissingColumn.
  ///
  /// In en, this message translates to:
  /// **'CSV is missing the \"{column}\" column.'**
  String csvMissingColumn(String column);

  /// No description provided for @csvRowMissingFields.
  ///
  /// In en, this message translates to:
  /// **'Row {row} needs a date, marker, and value.'**
  String csvRowMissingFields(int row);

  /// No description provided for @csvRowInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'Row {row} has an invalid date. Use YYYY-MM-DD.'**
  String csvRowInvalidDate(int row);

  /// No description provided for @csvRowInvalidCalendarDate.
  ///
  /// In en, this message translates to:
  /// **'Row {row} has an invalid calendar date.'**
  String csvRowInvalidCalendarDate(int row);

  /// No description provided for @csvNoRows.
  ///
  /// In en, this message translates to:
  /// **'No result rows were found in the CSV.'**
  String get csvNoRows;

  /// No description provided for @csvInvalidQuote.
  ///
  /// In en, this message translates to:
  /// **'The CSV contains an invalid quote.'**
  String get csvInvalidQuote;

  /// No description provided for @csvUnclosedQuote.
  ///
  /// In en, this message translates to:
  /// **'The CSV contains an unclosed quoted field.'**
  String get csvUnclosedQuote;

  /// No description provided for @csvInvalidQuoteFallback.
  ///
  /// In en, this message translates to:
  /// **'The CSV contains an invalid format: {error}'**
  String csvInvalidQuoteFallback(String error);

  /// No description provided for @addResult.
  ///
  /// In en, this message translates to:
  /// **'Add result'**
  String get addResult;

  /// No description provided for @addLabResult.
  ///
  /// In en, this message translates to:
  /// **'Add a lab result'**
  String get addLabResult;

  /// No description provided for @testMarker.
  ///
  /// In en, this message translates to:
  /// **'Test or marker *'**
  String get testMarker;

  /// No description provided for @testMarkerHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. HbA1c, glucose, LDL'**
  String get testMarkerHint;

  /// No description provided for @value.
  ///
  /// In en, this message translates to:
  /// **'Value *'**
  String get value;

  /// No description provided for @valueHint.
  ///
  /// In en, this message translates to:
  /// **'Enter it as printed'**
  String get valueHint;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @testDate.
  ///
  /// In en, this message translates to:
  /// **'Test date'**
  String get testDate;

  /// No description provided for @labOrHospital.
  ///
  /// In en, this message translates to:
  /// **'Lab or hospital'**
  String get labOrHospital;

  /// No description provided for @referenceRange.
  ///
  /// In en, this message translates to:
  /// **'Reference range (as printed)'**
  String get referenceRange;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @saveResult.
  ///
  /// In en, this message translates to:
  /// **'Save result'**
  String get saveResult;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @resultSaved.
  ///
  /// In en, this message translates to:
  /// **'Result saved on this phone.'**
  String get resultSaved;

  /// No description provided for @resultSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save result: {error}'**
  String resultSaveFailed(String error);

  /// No description provided for @clearProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear {profile} data?'**
  String clearProfileTitle(String profile);

  /// No description provided for @clearProfileBody.
  ///
  /// In en, this message translates to:
  /// **'This removes saved lab results for {profile} from this phone. Other profiles are not changed. This cannot be undone.'**
  String clearProfileBody(String profile);

  /// No description provided for @clearData.
  ///
  /// In en, this message translates to:
  /// **'Clear data'**
  String get clearData;

  /// No description provided for @profileDataCleared.
  ///
  /// In en, this message translates to:
  /// **'This profile’s saved data was cleared.'**
  String get profileDataCleared;

  /// No description provided for @clearFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not clear saved data: {error}'**
  String clearFailed(String error);

  /// No description provided for @visitCopied.
  ///
  /// In en, this message translates to:
  /// **'Visit summary copied to clipboard.'**
  String get visitCopied;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @privacyStorage.
  ///
  /// In en, this message translates to:
  /// **'Privacy & storage'**
  String get privacyStorage;

  /// No description provided for @clearProfileData.
  ///
  /// In en, this message translates to:
  /// **'Clear profile data'**
  String get clearProfileData;

  /// No description provided for @useDarkTheme.
  ///
  /// In en, this message translates to:
  /// **'Use dark theme'**
  String get useDarkTheme;

  /// No description provided for @useLightTheme.
  ///
  /// In en, this message translates to:
  /// **'Use light theme'**
  String get useLightTheme;

  /// No description provided for @themeChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save theme preference: {error}'**
  String themeChangeFailed(String error);

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @overviewHeadline.
  ///
  /// In en, this message translates to:
  /// **'A clearer picture over time.'**
  String get overviewHeadline;

  /// No description provided for @overviewIntro.
  ///
  /// In en, this message translates to:
  /// **'Keep results together from different labs, and bring them to your next appointment.'**
  String get overviewIntro;

  /// No description provided for @resultsStat.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get resultsStat;

  /// No description provided for @testTypes.
  ///
  /// In en, this message translates to:
  /// **'Test types'**
  String get testTypes;

  /// No description provided for @latest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get latest;

  /// No description provided for @yourTrends.
  ///
  /// In en, this message translates to:
  /// **'Your trends'**
  String get yourTrends;

  /// No description provided for @numericResultsSameUnit.
  ///
  /// In en, this message translates to:
  /// **'Numeric results · same unit'**
  String get numericResultsSameUnit;

  /// No description provided for @timelineStarts.
  ///
  /// In en, this message translates to:
  /// **'Your timeline starts here'**
  String get timelineStarts;

  /// No description provided for @importOrAddTimeline.
  ///
  /// In en, this message translates to:
  /// **'Import your CSV or add a result to see its history.'**
  String get importOrAddTimeline;

  /// No description provided for @chartRecordedOnly.
  ///
  /// In en, this message translates to:
  /// **'Chart shows recorded values only; it does not interpret them.'**
  String get chartRecordedOnly;

  /// No description provided for @recentResults.
  ///
  /// In en, this message translates to:
  /// **'Recent results'**
  String get recentResults;

  /// No description provided for @asEntered.
  ///
  /// In en, this message translates to:
  /// **'As entered'**
  String get asEntered;

  /// No description provided for @noResultsYet.
  ///
  /// In en, this message translates to:
  /// **'No results yet'**
  String get noResultsYet;

  /// No description provided for @resultsAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your health results will appear here after import.'**
  String get resultsAppearHere;

  /// No description provided for @welcomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Bring your records together'**
  String get welcomeHeadline;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Import this profile’s lab CSV from this phone. Its records stay separate from other profiles.'**
  String get welcomeBody;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search tests, labs, or notes'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @resultCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{# result} other{# results}}'**
  String resultCount(int count);

  /// No description provided for @noResultsImported.
  ///
  /// In en, this message translates to:
  /// **'No lab results imported'**
  String get noResultsImported;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get noMatches;

  /// No description provided for @useUpload.
  ///
  /// In en, this message translates to:
  /// **'Use the upload button to import your CSV.'**
  String get useUpload;

  /// No description provided for @tryDifferentSearch.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term.'**
  String get tryDifferentSearch;

  /// No description provided for @compareResults.
  ///
  /// In en, this message translates to:
  /// **'Compare your recorded values over time.'**
  String get compareResults;

  /// No description provided for @noNumericResults.
  ///
  /// In en, this message translates to:
  /// **'No numeric results to chart'**
  String get noNumericResults;

  /// No description provided for @noNumericResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'Import numeric lab results to view their timeline. Text values such as “Negative” remain in your results list.'**
  String get noNumericResultsMessage;

  /// No description provided for @testAndUnit.
  ///
  /// In en, this message translates to:
  /// **'Test and unit'**
  String get testAndUnit;

  /// No description provided for @numericResultsRange.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{# numeric result} other{# numeric results}} · {start} to {end}'**
  String numericResultsRange(int count, String start, String end);

  /// No description provided for @trendDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Values are shown as recorded. Different units are charted separately; this chart does not assess health or treatment progress.'**
  String get trendDisclaimer;

  /// No description provided for @visitIntro.
  ///
  /// In en, this message translates to:
  /// **'Take a record of what you entered to your appointment.'**
  String get visitIntro;

  /// No description provided for @healthVisitSummary.
  ///
  /// In en, this message translates to:
  /// **'Health visit summary'**
  String get healthVisitSummary;

  /// No description provided for @visitSummaryMeta.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{# result} other{# results}} · prepared {date}'**
  String visitSummaryMeta(int count, String date);

  /// No description provided for @copySummary.
  ///
  /// In en, this message translates to:
  /// **'Copy summary'**
  String get copySummary;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// No description provided for @pdfExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export visit summary?'**
  String get pdfExportTitle;

  /// No description provided for @pdfExportNotice.
  ///
  /// In en, this message translates to:
  /// **'The PDF includes all results for {profile} and may contain sensitive health information. After generating it, you can save, share, or print it. Anyone with access to the PDF may be able to view it.'**
  String pdfExportNotice(String profile);

  /// No description provided for @pdfExportContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get pdfExportContinue;

  /// No description provided for @pdfExportActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like to do with the PDF?'**
  String get pdfExportActionsTitle;

  /// No description provided for @pdfSave.
  ///
  /// In en, this message translates to:
  /// **'Save to device'**
  String get pdfSave;

  /// No description provided for @pdfShare.
  ///
  /// In en, this message translates to:
  /// **'Share PDF'**
  String get pdfShare;

  /// No description provided for @pdfPrint.
  ///
  /// In en, this message translates to:
  /// **'Print PDF'**
  String get pdfPrint;

  /// No description provided for @pdfSaved.
  ///
  /// In en, this message translates to:
  /// **'PDF saved.'**
  String get pdfSaved;

  /// No description provided for @pdfExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not generate or open the PDF: {error}'**
  String pdfExportFailed(String error);

  /// No description provided for @notesColumn.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesColumn;

  /// No description provided for @noResultsToSummarize.
  ///
  /// In en, this message translates to:
  /// **'No results to summarize'**
  String get noResultsToSummarize;

  /// No description provided for @importOrAddSummary.
  ///
  /// In en, this message translates to:
  /// **'Import your CSV or add results to prepare a visit summary.'**
  String get importOrAddSummary;

  /// No description provided for @summaryDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Summary reflects information entered or imported into Wellnote. Check it against original reports and discuss results with your clinician.'**
  String get summaryDisclaimer;

  /// No description provided for @range.
  ///
  /// In en, this message translates to:
  /// **'Range: {value}'**
  String range(String value);

  /// No description provided for @privacyCard.
  ///
  /// In en, this message translates to:
  /// **'Records are encrypted on this phone and app access is protected by your device lock. Profiles do not have separate sign-ins.'**
  String get privacyCard;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy & storage'**
  String get privacyTitle;

  /// No description provided for @privacyDetails.
  ///
  /// In en, this message translates to:
  /// **'Each profile’s lab results and names are encrypted on this phone. Wellnote has no account, server, or sync service. Opening the app requires your device authentication, but profiles do not have separate sign-ins. Android automatic backup is disabled. Encrypted backups require your recovery phrase. PDF exports and copied summaries are not protected by the app. These safeguards do not by themselves make Wellnote GDPR- or HIPAA-compliant.'**
  String get privacyDetails;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @recoverySetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your recovery phrase'**
  String get recoverySetupTitle;

  /// No description provided for @recoverySetupBody.
  ///
  /// In en, this message translates to:
  /// **'This phrase can recover the encryption key if the device key is lost. To restore records on another device, you also need an encrypted backup. Write it down and keep it somewhere private and safe.'**
  String get recoverySetupBody;

  /// No description provided for @recoveryPhraseWarning.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this phrase and an encrypted backup can access your records. Do not share it or store it with the backup.'**
  String get recoveryPhraseWarning;

  /// No description provided for @recoveryConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the 24 words to confirm you saved them'**
  String get recoveryConfirmHint;

  /// No description provided for @recoveryConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm phrase'**
  String get recoveryConfirmButton;

  /// No description provided for @recoveryEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore access'**
  String get recoveryEnterTitle;

  /// No description provided for @recoveryRestoreBody.
  ///
  /// In en, this message translates to:
  /// **'Your encrypted data is present, but its device key is unavailable. Enter the recovery phrase you saved when setting up Wellnote.'**
  String get recoveryRestoreBody;

  /// No description provided for @recoveryPhraseLabel.
  ///
  /// In en, this message translates to:
  /// **'Recovery phrase'**
  String get recoveryPhraseLabel;

  /// No description provided for @recoveryRestoreButton.
  ///
  /// In en, this message translates to:
  /// **'Restore access'**
  String get recoveryRestoreButton;

  /// No description provided for @appLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Wellnote is locked'**
  String get appLockedTitle;

  /// No description provided for @appLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Authenticate with your device screen lock to open your health records.'**
  String get appLockedBody;

  /// No description provided for @unlockButton.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlockButton;

  /// No description provided for @unlockReason.
  ///
  /// In en, this message translates to:
  /// **'Unlock Wellnote to view health records'**
  String get unlockReason;

  /// No description provided for @unlockFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication was not completed.'**
  String get unlockFailed;

  /// No description provided for @securitySetupFailed.
  ///
  /// In en, this message translates to:
  /// **'Wellnote could not securely open your records.'**
  String get securitySetupFailed;

  /// No description provided for @backupExportMenu.
  ///
  /// In en, this message translates to:
  /// **'Create encrypted backup'**
  String get backupExportMenu;

  /// No description provided for @backupRestoreMenu.
  ///
  /// In en, this message translates to:
  /// **'Restore encrypted backup'**
  String get backupRestoreMenu;

  /// No description provided for @backupExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Create an encrypted backup?'**
  String get backupExportTitle;

  /// No description provided for @backupExportNotice.
  ///
  /// In en, this message translates to:
  /// **'The backup contains all profiles and lab results, encrypted with your recovery phrase. Keep the backup file and phrase in separate safe places. Anyone who has both can access the records.'**
  String get backupExportNotice;

  /// No description provided for @backupExportButton.
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get backupExportButton;

  /// No description provided for @backupSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save encrypted backup'**
  String get backupSaveTitle;

  /// No description provided for @backupExportComplete.
  ///
  /// In en, this message translates to:
  /// **'Encrypted backup saved.'**
  String get backupExportComplete;

  /// No description provided for @backupRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore encrypted backup?'**
  String get backupRestoreTitle;

  /// No description provided for @backupRestoreNotice.
  ///
  /// In en, this message translates to:
  /// **'Records will be merged into this app. Existing profiles and results are kept; matching results are skipped. Enter the phrase used when that backup was created.'**
  String get backupRestoreNotice;

  /// No description provided for @backupRestoreButton.
  ///
  /// In en, this message translates to:
  /// **'Restore and merge'**
  String get backupRestoreButton;

  /// No description provided for @backupRestoreComplete.
  ///
  /// In en, this message translates to:
  /// **'Backup merged: {added} results added; {duplicates} matching results skipped.'**
  String backupRestoreComplete(int added, int duplicates);

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup operation failed: {error}'**
  String backupFailed(String error);

  /// No description provided for @summaryHeader.
  ///
  /// In en, this message translates to:
  /// **'Wellnote — Health visit summary'**
  String get summaryHeader;

  /// No description provided for @profileLabel.
  ///
  /// In en, this message translates to:
  /// **'Profile: {profile}'**
  String profileLabel(String profile);

  /// No description provided for @preparedDate.
  ///
  /// In en, this message translates to:
  /// **'Prepared {date}'**
  String preparedDate(String date);

  /// No description provided for @valuesAsEntered.
  ///
  /// In en, this message translates to:
  /// **'Values as entered; please verify against original reports.'**
  String get valuesAsEntered;

  /// No description provided for @dateColumn.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateColumn;

  /// No description provided for @testColumn.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get testColumn;

  /// No description provided for @valueColumn.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get valueColumn;

  /// No description provided for @unitColumn.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unitColumn;

  /// No description provided for @labColumn.
  ///
  /// In en, this message translates to:
  /// **'Lab'**
  String get labColumn;

  /// No description provided for @referenceColumn.
  ///
  /// In en, this message translates to:
  /// **'Reference range'**
  String get referenceColumn;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case 'ES':
            return AppLocalizationsEsEs();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsZhCn();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
