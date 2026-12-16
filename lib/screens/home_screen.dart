import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_localizations.dart';
import '../models/lab_result.dart';
import '../models/profile.dart';
import '../services/csv_importer.dart';
import '../services/result_store.dart';
import '../services/visit_summary_pdf.dart';
import '../widgets/trend_chart.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.store,
    required this.themeMode,
    required this.locale,
    required this.onThemeModeChanged,
    required this.onLocaleChanged,
  });

  final ResultStore? store;
  final ThemeMode themeMode;
  final Locale? locale;
  final Future<void> Function(ThemeMode mode) onThemeModeChanged;
  final Future<void> Function(Locale? locale) onLocaleChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _appGuideSeenKey = 'wellnote.app-guide-seen.v1';

  static const _languageOptions =
      <({String code, Locale locale, String label})>[
        (code: 'en', locale: Locale('en'), label: 'English'),
        (
          code: 'pt-BR',
          locale: Locale('pt', 'BR'),
          label: 'Português (Brasil)',
        ),
        (
          code: 'pt-PT',
          locale: Locale('pt', 'PT'),
          label: 'Português (Portugal)',
        ),
        (code: 'es-ES', locale: Locale('es', 'ES'), label: 'Español (España)'),
        (code: 'zh-CN', locale: Locale('zh', 'CN'), label: '中文（简体）'),
      ];

  late final _store = widget.store ?? ResultStore();
  final _searchController = TextEditingController();

  List<Profile> _profiles = [];
  String? _selectedProfileId;
  List<LabResult> _results = [];
  int _tabIndex = 0;
  bool _loading = true;
  bool _busy = false;
  bool _guideCheckScheduled = false;
  String? _loadError;
  String? _selectedTrend;
  String _searchQuery = '';

  AppLocalizations get _strings => AppLocalizations.of(context);

  Profile? get _selectedProfile {
    for (final profile in _profiles) {
      if (profile.id == _selectedProfileId) return profile;
    }
    return null;
  }

  String _profileDisplayName(Profile profile) =>
      profile.name == 'My profile' ? _strings.myProfile : profile.name;

  @override
  void initState() {
    super.initState();
    _loadResults();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadResults() async {
    try {
      final profileState = await _store.loadProfileState();
      final results = await _store.load(profileState.selectedProfileId);
      if (!mounted) return;
      setState(() {
        _profiles = profileState.profiles;
        _selectedProfileId = profileState.selectedProfileId;
        _results = results;
        _loading = false;
        _loadError = null;
        _keepTrendSelection();
      });
      if (!_guideCheckScheduled) {
        _guideCheckScheduled = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _showAppGuideIfNeeded();
        });
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = _strings.profileLoadFailed(error.toString());
      });
    }
  }

  Future<void> _switchProfile(String profileId) async {
    if (_busy || profileId == _selectedProfileId) return;
    setState(() => _busy = true);
    try {
      await _store.selectProfile(profileId);
      final results = await _store.load(profileId);
      if (!mounted) return;
      setState(() {
        _selectedProfileId = profileId;
        _results = results;
        _searchQuery = '';
        _searchController.clear();
        _busy = false;
        _keepTrendSelection();
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      _showMessage(_strings.profileSwitchFailed(error.toString()));
    }
  }

  Future<void> _addProfile() async {
    if (_busy || _loadError != null) return;
    var enteredName = '';
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_strings.addProfile),
        content: TextField(
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(labelText: _strings.profileName),
          onChanged: (value) => enteredName = value,
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              Navigator.pop(dialogContext, value.trim());
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(_strings.cancel),
          ),
          FilledButton(
            onPressed: () {
              if (enteredName.trim().isNotEmpty) {
                Navigator.pop(dialogContext, enteredName.trim());
              }
            },
            child: Text(_strings.create),
          ),
        ],
      ),
    );
    if (name == null || !mounted) return;

    setState(() => _busy = true);
    try {
      final profile = await _store.createProfile(name);
      await _store.selectProfile(profile.id);
      final results = await _store.load(profile.id);
      if (!mounted) return;
      setState(() {
        _profiles = [..._profiles, profile];
        _selectedProfileId = profile.id;
        _results = results;
        _searchQuery = '';
        _searchController.clear();
        _busy = false;
        _keepTrendSelection();
      });
      _showMessage(_strings.profileCreated);
    } catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      _showMessage(_strings.profileCreateFailed(error.toString()));
    }
  }

  void _onProfileMenuSelected(String value) {
    if (_busy) return;
    if (value == 'add-profile') {
      _addProfile();
    } else {
      _switchProfile(value);
    }
  }

  Future<void> _showAppGuideIfNeeded() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      if (!mounted || preferences.getBool(_appGuideSeenKey) == true) return;
      await _showAppGuide(preferences);
    } catch (error) {
      if (mounted) {
        _showMessage(_strings.appGuideSaveFailed(error.toString()));
      }
    }
  }

  Future<void> _showAppGuideSafely() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await _showAppGuide(preferences);
    } catch (error) {
      if (mounted) {
        _showMessage(_strings.appGuideSaveFailed(error.toString()));
      }
    }
  }

  Future<void> _showAppGuide(SharedPreferences preferences) async {
    await showDialog<void>(
      context: context,
      builder: (context) => _AppGuideDialog(
        title: _strings.appGuideTitle,
        skipLabel: _strings.appGuideSkip,
        nextLabel: _strings.appGuideNext,
        doneLabel: _strings.appGuideDone,
        stepLabel: _strings.appGuideStep,
        pages: [
          _GuidePage(
            icon: Icons.people_outline,
            title: _strings.appGuideProfilesTitle,
            body: _strings.appGuideProfilesBody,
          ),
          _GuidePage(
            icon: Icons.biotech_outlined,
            title: _strings.appGuideResultsTitle,
            body: _strings.appGuideResultsBody,
          ),
          _GuidePage(
            icon: Icons.show_chart,
            title: _strings.appGuideTrendsTitle,
            body: _strings.appGuideTrendsBody,
          ),
          _GuidePage(
            icon: Icons.assignment_outlined,
            title: _strings.appGuideVisitTitle,
            body: _strings.appGuideVisitBody,
          ),
        ],
      ),
    );
    final saved = await preferences.setBool(_appGuideSeenKey, true);
    if (!saved) {
      throw StateError('The app guide preference could not be saved.');
    }
  }

  Future<void> _toggleTheme() async {
    final mode = widget.themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    try {
      await widget.onThemeModeChanged(mode);
    } catch (error) {
      _showMessage(_strings.themeChangeFailed(error.toString()));
    }
  }

  Future<void> _showLanguagePicker() async {
    final selectedCode = widget.locale?.toLanguageTag() ?? 'system';
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_strings.appLanguage),
        content: SizedBox(
          width: 360,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _languageChoice(
                  dialogContext,
                  code: 'system',
                  label: _strings.useDeviceLanguage,
                  selectedCode: selectedCode,
                ),
                ..._languageOptions.map(
                  (option) => _languageChoice(
                    dialogContext,
                    code: option.code,
                    label: option.label,
                    selectedCode: selectedCode,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (choice == null) return;

    Locale? locale;
    if (choice != 'system') {
      locale = _languageOptions
          .firstWhere((option) => option.code == choice)
          .locale;
    }
    try {
      await widget.onLocaleChanged(locale);
    } catch (error) {
      if (mounted) {
        _showMessage(_strings.languageChangeFailed(error.toString()));
      }
    }
  }

  Widget _languageChoice(
    BuildContext dialogContext, {
    required String code,
    required String label,
    required String selectedCode,
  }) {
    final selected = code == selectedCode;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      selected: selected,
      leading: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_off,
      ),
      title: Text(label),
      onTap: () => Navigator.pop(dialogContext, code),
    );
  }

  List<_TrendGroup> get _trendGroups {
    final groups = <String, _TrendGroup>{};
    for (final result in _results) {
      if (result.numericValue == null) continue;
      final key = '${result.marker}\u001f${result.unit}';
      groups.putIfAbsent(
        key,
        () => _TrendGroup(key: key, marker: result.marker, unit: result.unit),
      );
      groups[key]!.results.add(result);
    }
    final list = groups.values.toList()
      ..sort((a, b) {
        final markerOrder = a.marker.compareTo(b.marker);
        return markerOrder == 0 ? a.unit.compareTo(b.unit) : markerOrder;
      });
    return list;
  }

  _TrendGroup? get _activeTrend {
    final groups = _trendGroups;
    if (groups.isEmpty) return null;
    return groups.firstWhere(
      (group) => group.key == _selectedTrend,
      orElse: () => groups.first,
    );
  }

  void _keepTrendSelection() {
    final groups = _trendGroups;
    if (groups.isEmpty) {
      _selectedTrend = null;
    } else if (!groups.any((group) => group.key == _selectedTrend)) {
      _selectedTrend = groups.first.key;
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _exportEncryptedBackup() async {
    if (_busy || _loadError != null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_strings.backupExportTitle),
        content: Text(_strings.backupExportNotice),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(_strings.backupExportButton),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);
    try {
      final bytes = await _store.createEncryptedBackup();
      final uri = await FilePicker.saveFile(
        fileName: 'wellnote-backup.wellnote',
        mimeType: 'application/octet-stream',
        dialogTitle: _strings.backupSaveTitle,
        bytes: bytes,
      );
      if (!mounted) return;
      if (uri != null) _showMessage(_strings.backupExportComplete);
    } catch (error) {
      if (mounted) _showMessage(_strings.backupFailed(error.toString()));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _restoreEncryptedBackup() async {
    if (_busy || _loadError != null) return;
    setState(() => _busy = true);
    final recoveryController = TextEditingController();
    try {
      final selection = await FilePicker.pickFiles(type: FileType.any);
      if (selection.isEmpty || !mounted) return;
      final file = selection.single;
      if (!file.name.toLowerCase().endsWith('.wellnote')) {
        throw const FormatException('Choose a Wellnote .wellnote backup file.');
      }
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(_strings.backupRestoreTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(_strings.backupRestoreNotice),
              const SizedBox(height: 12),
              TextField(
                controller: recoveryController,
                decoration: InputDecoration(
                  labelText: _strings.recoveryPhraseLabel,
                ),
                minLines: 2,
                maxLines: 4,
                autocorrect: false,
                enableSuggestions: false,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(_strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(_strings.backupRestoreButton),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
      final summary = await _store.restoreEncryptedBackup(
        bytes,
        recoveryController.text,
      );
      final refreshed = await _store.load(_selectedProfileId!);
      if (!mounted) return;
      setState(() {
        _results = refreshed;
        _keepTrendSelection();
      });
      _showMessage(
        _strings.backupRestoreComplete(summary.added, summary.duplicates),
      );
    } catch (error) {
      if (mounted) _showMessage(_strings.backupFailed(error.toString()));
    } finally {
      recoveryController.dispose();
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _importCsv() async {
    if (_busy || _loadError != null) return;
    final profileId = _selectedProfileId!;
    final profileName = _profileDisplayName(_selectedProfile!);
    setState(() => _busy = true);
    try {
      final selection = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['csv'],
      );
      if (selection.isEmpty) {
        if (mounted) setState(() => _busy = false);
        return;
      }
      final bytes = await selection.single.readAsBytes();

      final parsed = CsvImporter.parse(utf8.decode(bytes));
      if (!mounted) return;
      final shouldImport = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(_strings.importTitle),
          content: Text(_strings.importReady(parsed.length, profileName)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(_strings.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(_strings.import),
            ),
          ],
        ),
      );
      if (shouldImport != true || !mounted) {
        if (mounted) setState(() => _busy = false);
        return;
      }

      final summary = await _store.importResults(profileId, parsed);
      final refreshed = await _store.load(profileId);
      if (!mounted) return;
      setState(() {
        _results = refreshed;
        _busy = false;
        _keepTrendSelection();
      });
      _showMessage(_strings.importSummary(summary.added, summary.duplicates));
    } on FormatException catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      _showMessage(_strings.csvNotImported(_csvErrorMessage(error.message)));
    } catch (error) {
      if (!mounted) return;
      setState(() => _busy = false);
      _showMessage(_strings.csvImportFailed(error.toString()));
    }
  }

  String _csvErrorMessage(String message) {
    final strings = _strings;
    if (message == 'The CSV file is empty.') return strings.csvEmpty;
    if (message == 'No result rows were found in the CSV.') {
      return strings.csvNoRows;
    }
    if (message == 'The CSV contains an invalid quote.') {
      return strings.csvInvalidQuote;
    }
    if (message == 'The CSV contains an unclosed quoted field.') {
      return strings.csvUnclosedQuote;
    }

    final missingColumn = RegExp(r'^CSV is missing the "(.+)" column\.$')
        .firstMatch(message);
    if (missingColumn != null) {
      return strings.csvMissingColumn(missingColumn.group(1)!);
    }

    final missingFields = RegExp(
      r'^Row (\d+) needs a date, marker, and value\.$',
    ).firstMatch(message);
    if (missingFields != null) {
      return strings.csvRowMissingFields(int.parse(missingFields.group(1)!));
    }

    final invalidDate = RegExp(
      r'^Row (\d+) has an invalid date\. Use YYYY-MM-DD\.$',
    ).firstMatch(message);
    if (invalidDate != null) {
      return strings.csvRowInvalidDate(int.parse(invalidDate.group(1)!));
    }

    final invalidCalendarDate = RegExp(
      r'^Row (\d+) has an invalid calendar date\.$',
    ).firstMatch(message);
    if (invalidCalendarDate != null) {
      return strings.csvRowInvalidCalendarDate(
        int.parse(invalidCalendarDate.group(1)!),
      );
    }
    return strings.csvInvalidQuoteFallback(message);
  }

  Future<void> _addResult() async {
    if (_busy || _loadError != null) return;
    final formKey = GlobalKey<FormState>();
    final markerController = TextEditingController();
    final valueController = TextEditingController();
    final unitController = TextEditingController();
    final labController = TextEditingController();
    final referenceController = TextEditingController();
    final notesController = TextEditingController();
    var date = DateTime.now();

    final result = await showDialog<LabResult>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, updateDialog) => AlertDialog(
          title: Text(_strings.addLabResult),
          content: SizedBox(
            width: 440,
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: markerController,
                      decoration: InputDecoration(
                        labelText: _strings.testMarker,
                        hintText: _strings.testMarkerHint,
                      ),
                      textCapitalization: TextCapitalization.sentences,
                      validator: _required,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: valueController,
                      decoration: InputDecoration(
                        labelText: _strings.value,
                        hintText: _strings.valueHint,
                      ),
                      validator: _required,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: unitController,
                      decoration: InputDecoration(labelText: _strings.unit),
                    ),
                    const SizedBox(height: 12),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.calendar_today_outlined),
                      title: Text(_strings.testDate),
                      subtitle: Text(_formatDate(date)),
                      onTap: () async {
                        final selected = await showDatePicker(
                          context: context,
                          initialDate: date,
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now().add(
                            const Duration(days: 366),
                          ),
                        );
                        if (selected != null) {
                          updateDialog(() => date = selected);
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: labController,
                      decoration: InputDecoration(
                        labelText: _strings.labOrHospital,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: referenceController,
                      decoration: InputDecoration(
                        labelText: _strings.referenceRange,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: notesController,
                      decoration: InputDecoration(labelText: _strings.notes),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(_strings.cancel),
            ),
            FilledButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                Navigator.pop(
                  dialogContext,
                  LabResult(
                    date: DateTime(date.year, date.month, date.day),
                    marker: markerController.text.trim(),
                    value: valueController.text.trim(),
                    unit: unitController.text.trim(),
                    lab: labController.text.trim(),
                    reference: referenceController.text.trim(),
                    notes: notesController.text.trim(),
                  ),
                );
              },
              child: Text(_strings.saveResult),
            ),
          ],
        ),
      ),
    );

    markerController.dispose();
    valueController.dispose();
    unitController.dispose();
    labController.dispose();
    referenceController.dispose();
    notesController.dispose();

    if (result == null || !mounted) return;
    try {
      final profileId = _selectedProfileId!;
      await _store.add(profileId, result);
      final refreshed = await _store.load(profileId);
      if (!mounted) return;
      setState(() {
        _results = refreshed;
        _keepTrendSelection();
      });
      _showMessage(_strings.resultSaved);
    } catch (error) {
      if (!mounted) return;
      _showMessage(_strings.resultSaveFailed(error.toString()));
    }
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? _strings.required : null;

  Future<void> _clearData() async {
    if (_loadError != null || _busy) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          _strings.clearProfileTitle(
            _selectedProfile == null
                ? _strings.myProfile
                : _profileDisplayName(_selectedProfile!),
          ),
        ),
        content: Text(
          _strings.clearProfileBody(
            _selectedProfile == null
                ? _strings.myProfile
                : _profileDisplayName(_selectedProfile!),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(_strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(_strings.clearData),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await _store.clear(_selectedProfileId!);
      if (!mounted) return;
      setState(() {
        _results = [];
        _selectedTrend = null;
      });
      _showMessage(_strings.profileDataCleared);
    } catch (error) {
      if (!mounted) return;
      _showMessage(_strings.clearFailed(error.toString()));
    }
  }

  Future<void> _copyVisitSummary() async {
    final lines = <String>[
      _strings.summaryHeader,
      _strings.profileLabel(
        _selectedProfile == null
            ? _strings.myProfile
            : _profileDisplayName(_selectedProfile!),
      ),
      _strings.preparedDate(_formatDate(DateTime.now())),
      '',
      _strings.valuesAsEntered,
      '',
      [
        _strings.dateColumn,
        _strings.testColumn,
        _strings.valueColumn,
        _strings.unitColumn,
        _strings.labColumn,
        _strings.referenceColumn,
      ].join(' | '),
      ..._results.map(
        (result) => [
          result.dateKey,
          result.marker,
          result.value,
          result.unit,
          result.lab,
          result.reference,
        ].join(' | '),
      ),
    ];
    await Clipboard.setData(ClipboardData(text: lines.join('\n')));
    if (!mounted) return;
    _showMessage(_strings.visitCopied);
  }

  Future<void> _exportVisitSummaryPdf() async {
    if (_busy || _results.isEmpty) return;
    final profileName = _selectedProfile == null
        ? _strings.myProfile
        : _profileDisplayName(_selectedProfile!);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_strings.pdfExportTitle),
        content: Text(_strings.pdfExportNotice(profileName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(_strings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(_strings.pdfExportContinue),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);
    try {
      final pdf = VisitSummaryPdf(
        title: _strings.summaryHeader,
        profile: _strings.profileLabel(profileName),
        preparedDate: _strings.preparedDate(_formatDate(DateTime.now())),
        resultHeaders: [
          _strings.dateColumn,
          _strings.valueColumn,
          _strings.unitColumn,
          _strings.labColumn,
          _strings.referenceColumn,
          _strings.notesColumn,
        ],
        chartCaption: _strings.numericResultsSameUnit,
        disclaimer: _strings.summaryDisclaimer,
        results: List.of(_results),
        formatDate: _formatDate,
      );
      final format = PdfPageFormat.a4.landscape;
      final bytes = await pdf.generate();
      if (!mounted) return;
      setState(() => _busy = false);

      final action = await showDialog<_PdfExportAction>(
        context: context,
        builder: (dialogContext) => SimpleDialog(
          title: Text(_strings.pdfExportActionsTitle),
          children: [
            SimpleDialogOption(
              onPressed: () =>
                  Navigator.pop(dialogContext, _PdfExportAction.save),
              child: _pdfAction(Icons.download_outlined, _strings.pdfSave),
            ),
            SimpleDialogOption(
              onPressed: () =>
                  Navigator.pop(dialogContext, _PdfExportAction.share),
              child: _pdfAction(Icons.share_outlined, _strings.pdfShare),
            ),
            SimpleDialogOption(
              onPressed: () =>
                  Navigator.pop(dialogContext, _PdfExportAction.print),
              child: _pdfAction(Icons.print_outlined, _strings.pdfPrint),
            ),
          ],
        ),
      );
      if (!mounted || action == null) return;

      switch (action) {
        case _PdfExportAction.save:
          final savedFile = await FilePicker.saveFile(
            fileName: 'visit-summary.pdf',
            bytes: bytes,
            mimeType: 'application/pdf',
            dialogTitle: _strings.pdfSave,
          );
          if (savedFile != null && mounted) _showMessage(_strings.pdfSaved);
        case _PdfExportAction.share:
          await Printing.sharePdf(
            bytes: bytes,
            filename: 'visit-summary.pdf',
            subject: _strings.summaryHeader,
          );
        case _PdfExportAction.print:
          await Printing.layoutPdf(
            name: _strings.summaryHeader,
            format: format,
            onLayout: (_) async => bytes,
          );
      }
    } catch (error) {
      if (!mounted) return;
      if (_busy) setState(() => _busy = false);
      _showMessage(_strings.pdfExportFailed(error.toString()));
    }
  }

  Widget _pdfAction(IconData icon, String label) =>
      Row(children: [Icon(icon), const SizedBox(width: 12), Text(label)]);

  String _formatDate(DateTime date) =>
      MaterialLocalizations.of(context).formatMediumDate(date);

  String _trendLabel(_TrendGroup group) =>
      group.unit.isEmpty ? group.marker : '${group.marker} · ${group.unit}';

  @override
  Widget build(BuildContext context) {
    final titles = [
      _strings.overview,
      _strings.results,
      _strings.trends,
      _strings.visitSummary,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titles[_tabIndex], style: const TextStyle(fontSize: 18)),
            if (_selectedProfile case final profile?)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PopupMenuButton<String>(
                    tooltip: _strings.switchProfile,
                    padding: EdgeInsets.zero,
                    onSelected: _onProfileMenuSelected,
                    itemBuilder: (context) {
                      final entries = _profiles
                          .map<PopupMenuEntry<String>>(
                            (item) => PopupMenuItem<String>(
                              value: item.id,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(_profileDisplayName(item)),
                                  ),
                                  if (item.id == _selectedProfileId)
                                    const Icon(Icons.check, size: 18),
                                ],
                              ),
                            ),
                          )
                          .toList();
                      entries
                        ..add(const PopupMenuDivider())
                        ..add(
                          PopupMenuItem<String>(
                            value: 'add-profile',
                            child: Text(_strings.addProfile),
                          ),
                        );
                      return entries;
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _profileDisplayName(profile),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 11),
                        ),
                        const Icon(Icons.arrow_drop_down, size: 16),
                      ],
                    ),
                  ),
                  Text(
                    _strings.savedOnPhone,
                    style: TextStyle(
                      fontSize: 10,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: _strings.importCsv,
            onPressed: _busy || _loadError != null ? null : _importCsv,
            icon: _busy
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.file_upload_outlined),
          ),
          PopupMenuButton<String>(
            tooltip: _strings.moreOptions,
            onSelected: (value) {
              if (value == 'clear') _clearData();
              if (value == 'privacy') _showPrivacy();
              if (value == 'backup-export') _exportEncryptedBackup();
              if (value == 'backup-restore') _restoreEncryptedBackup();
              if (value == 'theme') _toggleTheme();
              if (value == 'language') _showLanguagePicker();
              if (value == 'app-guide') _showAppGuideSafely();
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'app-guide', child: Text(_strings.appGuide)),
              PopupMenuItem(
                value: 'privacy',
                child: Text(_strings.privacyStorage),
              ),
              PopupMenuItem(
                value: 'backup-export',
                child: Text(_strings.backupExportMenu),
              ),
              PopupMenuItem(
                value: 'backup-restore',
                child: Text(_strings.backupRestoreMenu),
              ),
              PopupMenuItem(
                value: 'clear',
                child: Text(_strings.clearProfileData),
              ),
              PopupMenuItem(
                value: 'theme',
                child: Text(
                  widget.themeMode == ThemeMode.dark
                      ? _strings.useLightTheme
                      : _strings.useDarkTheme,
                ),
              ),
              PopupMenuItem(value: 'language', child: Text(_strings.language)),
            ],
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? _errorState()
          : SafeArea(
              top: false,
              child: IndexedStack(
                index: _tabIndex,
                children: [
                  _overviewPage(),
                  _resultsPage(),
                  _trendsPage(),
                  _visitPage(),
                ],
              ),
            ),
      floatingActionButton: _loading || _loadError != null
          ? null
          : FloatingActionButton.extended(
              onPressed: _busy ? null : _addResult,
              icon: const Icon(Icons.add),
              label: Text(_strings.addResult),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (index) => setState(() => _tabIndex = index),
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.space_dashboard_outlined),
            selectedIcon: Icon(Icons.space_dashboard_rounded),
            label: _strings.overview,
          ),
          NavigationDestination(
            icon: Icon(Icons.biotech_outlined),
            selectedIcon: Icon(Icons.biotech),
            label: _strings.results,
          ),
          NavigationDestination(
            icon: Icon(Icons.show_chart),
            label: _strings.trends,
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment_rounded),
            label: _strings.visitSummary,
          ),
        ],
      ),
    );
  }

  Widget _errorState() => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 40),
          const SizedBox(height: 12),
          Text(_loadError!, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {
              setState(() {
                _loading = true;
                _loadError = null;
              });
              _loadResults();
            },
            child: Text(_strings.tryAgain),
          ),
        ],
      ),
    ),
  );

  Widget _overviewPage() {
    final latest = _results.isNotEmpty ? _results.first.date : null;
    final recent = _results.take(5).toList();
    final trend = _activeTrend;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 108),
      children: [
        Text(
          _strings.overviewHeadline,
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.5),
        ),
        const SizedBox(height: 7),
        Text(
          _strings.overviewIntro,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 18),
        if (_results.isEmpty) ...[_welcomeCard(), const SizedBox(height: 16)],
        Row(
          children: [
            Expanded(
              child: _statCard(
                icon: Icons.biotech_outlined,
                label: _strings.resultsStat,
                value: '${_results.length}',
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: _statCard(
                icon: Icons.category_outlined,
                label: _strings.testTypes,
                value: '${_results.map((item) => item.marker).toSet().length}',
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: _statCard(
                icon: Icons.calendar_month_outlined,
                label: _strings.latest,
                value: latest == null
                    ? '—'
                    : MaterialLocalizations.of(context).formatShortDate(latest),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _sectionTitle(_strings.yourTrends, _strings.numericResultsSameUnit),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: _results.isEmpty || trend == null
                ? _EmptyPanel(
                    icon: Icons.show_chart,
                    title: _strings.timelineStarts,
                    message: _strings.importOrAddTimeline,
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _trendLabel(trend),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      TrendChart(results: trend.results),
                      Text(
                        _strings.chartRecordedOnly,
                        style: TextStyle(
                          fontSize: 11,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 20),
        _sectionTitle(_strings.recentResults, _strings.asEntered),
        const SizedBox(height: 8),
        if (recent.isEmpty)
          _EmptyPanel(
            icon: Icons.description_outlined,
            title: _strings.noResultsYet,
            message: _strings.resultsAppearHere,
          )
        else
          ...recent.map(_resultCard),
        const SizedBox(height: 16),
        _privacyCard(),
      ],
    );
  }

  Widget _welcomeCard() => Card(
    color: Theme.of(context).colorScheme.primaryContainer,
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.health_and_safety_outlined, size: 27),
          const SizedBox(height: 10),
          Text(
            _strings.welcomeHeadline,
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(
            _strings.welcomeBody,
            style: TextStyle(
              height: 1.45,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _busy ? null : _importCsv,
            icon: const Icon(Icons.file_upload_outlined),
            label: Text(_strings.importCsv),
          ),
        ],
      ),
    ),
  );

  Widget _statCard({
    required IconData icon,
    required String label,
    required String value,
  }) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 10),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 11,
            ),
          ),
        ],
      ),
    ),
  );

  Widget _resultsPage() {
    final query = _searchQuery.trim().toLowerCase();
    final filtered = _results.where((result) {
      final text = [
        result.marker,
        result.value,
        result.unit,
        result.lab,
        result.reference,
        result.notes,
      ].join(' ').toLowerCase();
      return query.isEmpty || text.contains(query);
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 108),
      children: [
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _searchQuery = value),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: _strings.searchHint,
            suffixIcon: _searchQuery.isEmpty
                ? null
                : IconButton(
                    tooltip: _strings.clearSearch,
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _searchQuery = '');
                    },
                    icon: const Icon(Icons.close),
                  ),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: OutlinedButton.icon(
            onPressed: _busy ? null : _importCsv,
            icon: const Icon(Icons.file_upload_outlined),
            label: Text(_strings.importCsv),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          _strings.resultCount(filtered.length),
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        if (filtered.isEmpty)
          _EmptyPanel(
            icon: Icons.search_off,
            title: _results.isEmpty
                ? _strings.noResultsImported
                : _strings.noMatches,
            message: _results.isEmpty
                ? _strings.useUpload
                : _strings.tryDifferentSearch,
          )
        else
          ...filtered.map(_resultCard),
      ],
    );
  }

  Widget _trendsPage() {
    final groups = _trendGroups;
    final selected = _activeTrend;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 108),
      children: [
        Text(
          _strings.compareResults,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        if (groups.isEmpty)
          _EmptyPanel(
            icon: Icons.show_chart,
            title: _strings.noNumericResults,
            message: _strings.noNumericResultsMessage,
          )
        else ...[
          DropdownButtonFormField<String>(
            initialValue: selected?.key,
            isExpanded: true,
            decoration: InputDecoration(labelText: _strings.testAndUnit),
            items: groups
                .map(
                  (group) => DropdownMenuItem(
                    value: group.key,
                    child: Text(
                      _trendLabel(group),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() => _selectedTrend = value),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: selected == null
                  ? const SizedBox.shrink()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _trendLabel(selected),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _strings.numericResultsRange(
                            selected.results.length,
                            _formatDate(selected.results.last.date),
                            _formatDate(selected.results.first.date),
                          ),
                          style: TextStyle(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TrendChart(results: selected.results),
                        const SizedBox(height: 8),
                        Text(
                          _strings.trendDisclaimer,
                          style: TextStyle(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                            fontSize: 11,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _visitPage() {
    final grouped = <String, List<LabResult>>{};
    for (final result in _results) {
      grouped.putIfAbsent(result.marker, () => []).add(result);
    }
    final markers = grouped.keys.toList()..sort();

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 108),
      children: [
        Text(
          _strings.visitIntro,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _strings.healthVisitSummary,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  _strings.visitSummaryMeta(
                    _results.length,
                    _formatDate(DateTime.now()),
                  ),
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: _results.isEmpty ? null : _copyVisitSummary,
                      icon: const Icon(Icons.copy_outlined),
                      label: Text(_strings.copySummary),
                    ),
                    OutlinedButton.icon(
                      onPressed: _results.isEmpty || _busy
                          ? null
                          : _exportVisitSummaryPdf,
                      icon: const Icon(Icons.picture_as_pdf_outlined),
                      label: Text(_strings.exportPdf),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        if (_results.isEmpty)
          _EmptyPanel(
            icon: Icons.assignment_outlined,
            title: _strings.noResultsToSummarize,
            message: _strings.importOrAddSummary,
          )
        else
          ...markers.map(
            (marker) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ExpansionTile(
                  title: Text(
                    marker,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    _strings.resultCount(grouped[marker]!.length),
                    style: const TextStyle(fontSize: 12),
                  ),
                  children: grouped[marker]!.map(_resultRow).toList(),
                ),
              ),
            ),
          ),
        const SizedBox(height: 8),
        Text(
          _strings.summaryDisclaimer,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 11,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _resultCard(LabResult result) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: _resultRow(result),
    ),
  );

  Widget _resultRow(LabResult result) {
    final details = <String>[
      _formatDate(result.date),
      if (result.lab.isNotEmpty) result.lab,
      if (result.reference.isNotEmpty) _strings.range(result.reference),
      if (result.notes.isNotEmpty) result.notes,
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.marker,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  details.join(' · '),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 11,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${result.value}${result.unit.isEmpty ? '' : ' ${result.unit}'}',
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, String subtitle) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      Flexible(
        child: Text(
          subtitle,
          textAlign: TextAlign.end,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 11,
          ),
        ),
      ),
    ],
  );

  Widget _privacyCard() {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.lock_outline,
              size: 18,
              color: scheme.onSecondaryContainer,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _strings.privacyCard,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: scheme.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPrivacy() => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(_strings.privacyTitle),
      content: Text(_strings.privacyDetails),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(_strings.close),
        ),
      ],
    ),
  );
}

class _GuidePage {
  const _GuidePage({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;
}

class _AppGuideDialog extends StatefulWidget {
  const _AppGuideDialog({
    required this.title,
    required this.skipLabel,
    required this.nextLabel,
    required this.doneLabel,
    required this.stepLabel,
    required this.pages,
  });

  final String title;
  final String skipLabel;
  final String nextLabel;
  final String doneLabel;
  final String Function(int current, int total) stepLabel;
  final List<_GuidePage> pages;

  @override
  State<_AppGuideDialog> createState() => _AppGuideDialogState();
}

class _AppGuideDialogState extends State<_AppGuideDialog> {
  final _pageController = PageController();
  int _pageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLastPage = _pageIndex == widget.pages.length - 1;

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  widget.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: (_pageIndex + 1) / widget.pages.length,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    widget.stepLabel(_pageIndex + 1, widget.pages.length),
                    style: theme.textTheme.labelMedium,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 210,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.pages.length,
                  onPageChanged: (index) => setState(() => _pageIndex = index),
                  itemBuilder: (context, index) {
                    final page = widget.pages[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Center(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 32,
                                backgroundColor:
                                    theme.colorScheme.primaryContainer,
                                foregroundColor:
                                    theme.colorScheme.onPrimaryContainer,
                                child: Icon(page.icon, size: 32),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                page.title,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                page.body,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(widget.skipLabel),
                  ),
                  FilledButton(
                    onPressed: () {
                      if (isLastPage) {
                        Navigator.pop(context);
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOut,
                        );
                      }
                    },
                    child: Text(
                      isLastPage ? widget.doneLabel : widget.nextLabel,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _PdfExportAction { save, share, print }

class _TrendGroup {
  _TrendGroup({required this.key, required this.marker, required this.unit});

  final String key;
  final String marker;
  final String unit;
  final List<LabResult> results = [];
}

class _EmptyPanel extends StatelessWidget {
  const _EmptyPanel({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      child: Column(
        children: [
          Icon(icon, size: 30, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.45,
              fontSize: 12,
            ),
          ),
        ],
      ),
    ),
  );
}
