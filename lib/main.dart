import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/app_localizations.dart';
import 'screens/home_screen.dart';
import 'services/device_authenticator.dart';
import 'services/health_vault.dart';
import 'widgets/security_gate.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WellnoteApp());
}

class WellnoteApp extends StatefulWidget {
  const WellnoteApp({super.key, this.locale, this.vault, this.authenticator});

  final Locale? locale;
  final HealthVault? vault;
  final DeviceAuthenticator? authenticator;

  @override
  State<WellnoteApp> createState() => _WellnoteAppState();
}

class _WellnoteAppState extends State<WellnoteApp> {
  static const _themeModeKey = 'wellnote.theme-mode.v1';
  static const _localeKey = 'wellnote.locale.v1';
  static const _green = Color(0xFF2F6957);
  static const _availableLocales = <String, Locale>{
    'en': Locale('en'),
    'pt-BR': Locale('pt', 'BR'),
    'pt-PT': Locale('pt', 'PT'),
    'es-ES': Locale('es', 'ES'),
    'zh-CN': Locale('zh', 'CN'),
  };

  late final HealthVault _vault = widget.vault ?? HealthVault();
  late final DeviceAuthenticator _authenticator =
      widget.authenticator ?? LocalDeviceAuthenticator();
  final _relocked = ValueNotifier(false);
  final _unlockRequest = ValueNotifier<Future<bool> Function()?>(null);
  ThemeMode _themeMode = ThemeMode.light;
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    _restorePreferences();
  }

  @override
  void dispose() {
    _relocked.dispose();
    _unlockRequest.dispose();
    super.dispose();
  }

  Future<void> _restorePreferences() async {
    final preferences = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      if (preferences.getString(_themeModeKey) == 'dark') {
        _themeMode = ThemeMode.dark;
      }
      _locale = _localeForTag(preferences.getString(_localeKey));
    });
  }

  Future<void> _setThemeMode(ThemeMode mode) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(_themeModeKey, mode.name);
    if (!saved) throw StateError('The theme preference could not be saved.');
    if (mounted) setState(() => _themeMode = mode);
  }

  Future<void> _setLocale(Locale? locale) async {
    final tag = locale?.toLanguageTag() ?? 'system';
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(_localeKey, tag);
    if (!saved) throw StateError('The language preference could not be saved.');
    if (mounted) setState(() => _locale = locale);
  }

  Locale? _localeForTag(String? tag) {
    for (final entry in _availableLocales.entries) {
      if (entry.key == tag) return entry.value;
    }
    return null;
  }

  ThemeData _theme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final background = isDark
        ? const Color(0xFF101512)
        : const Color(0xFFF5F7F4);
    final card = isDark ? const Color(0xFF18211C) : Colors.white;
    final outline = isDark ? const Color(0xFF344139) : const Color(0xFFE7ECE8);
    final inputOutline = isDark
        ? const Color(0xFF3A4840)
        : const Color(0xFFE1E8E3);
    final scheme = ColorScheme.fromSeed(
      seedColor: _green,
      brightness: brightness,
      surface: isDark ? const Color(0xFF141B17) : const Color(0xFFFAFBF9),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: outline),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: inputOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: inputOutline),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Wellnote',
    locale: _locale ?? widget.locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    debugShowCheckedModeBanner: false,
    theme: _theme(Brightness.light),
    darkTheme: _theme(Brightness.dark),
    themeMode: _themeMode,
    builder: (context, child) => ValueListenableBuilder<bool>(
      valueListenable: _relocked,
      builder: (context, isRelocked, _) => Stack(
        fit: StackFit.expand,
        children: [
          if (child case final navigator?)
            Offstage(offstage: isRelocked, child: navigator),
          if (isRelocked)
            Positioned.fill(
              child: _RelockOverlay(onUnlock: _unlockRequest.value),
            ),
        ],
      ),
    ),
    home: SecurityGate(
      vault: _vault,
      authenticator: _authenticator,
      relocked: _relocked,
      unlockRequest: _unlockRequest,
      childBuilder: (store) => HomeScreen(
        store: store,
        themeMode: _themeMode,
        locale: _locale ?? widget.locale,
        onThemeModeChanged: _setThemeMode,
        onLocaleChanged: _setLocale,
      ),
    ),
  );
}

class _RelockOverlay extends StatefulWidget {
  const _RelockOverlay({required this.onUnlock});

  final Future<bool> Function()? onUnlock;

  @override
  State<_RelockOverlay> createState() => _RelockOverlayState();
}

class _RelockOverlayState extends State<_RelockOverlay> {
  bool _busy = false;
  String? _error;

  Future<void> _unlock(AppLocalizations strings) async {
    final onUnlock = widget.onUnlock;
    if (_busy || onUnlock == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (!await onUnlock()) _error = strings.unlockFailed;
    } catch (error) {
      _error = error.toString();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Scaffold(
        appBar: AppBar(title: Text(strings.appLockedTitle)),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 48),
                  const SizedBox(height: 16),
                  Text(strings.appLockedBody, textAlign: TextAlign.center),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _busy ? null : () => _unlock(strings),
                    child: _busy
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(strings.unlockButton),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
