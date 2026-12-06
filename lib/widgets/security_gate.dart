import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/device_authenticator.dart';
import '../services/health_vault.dart';
import '../services/result_store.dart';

class SecurityGate extends StatefulWidget {
  const SecurityGate({
    super.key,
    required this.vault,
    required this.authenticator,
    required this.relocked,
    required this.unlockRequest,
    required this.childBuilder,
  });

  final HealthVault vault;
  final DeviceAuthenticator authenticator;
  final ValueNotifier<bool> relocked;
  final ValueNotifier<Future<bool> Function()?> unlockRequest;
  final Widget Function(ResultStore store) childBuilder;

  @override
  State<SecurityGate> createState() => _SecurityGateState();
}

enum _GatePage {
  loading,
  setupRecovery,
  enterRecovery,
  locked,
  unlocked,
  error,
}

class _SecurityGateState extends State<SecurityGate>
    with WidgetsBindingObserver {
  late final ResultStore _store = ResultStore(vault: widget.vault);
  final _recoveryController = TextEditingController();
  _GatePage _page = _GatePage.loading;
  String? _recoveryPhrase;
  String? _error;
  bool _busy = false;
  bool _hasUnlocked = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initialize();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _recoveryController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed && _page == _GatePage.unlocked) {
      widget.unlockRequest.value = _authenticate;
      widget.relocked.value = true;
      setState(() => _page = _GatePage.locked);
    }
  }

  Future<void> _initialize() async {
    try {
      await _store.prepare();
      if (!mounted) return;
      if (!await widget.vault.isRecoveryConfirmed()) {
        final phrase = await widget.vault.recoveryPhrase();
        if (!mounted) return;
        setState(() {
          _recoveryPhrase = phrase;
          _page = _GatePage.setupRecovery;
        });
        return;
      }
      await _store.initialize();
      await _authenticate();
    } on VaultRecoveryRequired {
      if (mounted) setState(() => _page = _GatePage.enterRecovery);
    } catch (error) {
      _showError(error);
    }
  }

  Future<void> _confirmRecoveryPhrase() async {
    await _runBusy(() async {
      await widget.vault.confirmRecoveryPhrase(_recoveryController.text);
      await _store.initialize();
      _recoveryController.clear();
      if (mounted) setState(() => _recoveryPhrase = null);
      try {
        await _authenticate();
      } catch (error) {
        _showError(error);
      }
    });
  }

  Future<void> _restoreFromRecoveryPhrase() async {
    await _runBusy(() async {
      await widget.vault.recover(_recoveryController.text);
      await _store.initialize();
      await widget.vault.confirmRecoveryPhrase(_recoveryController.text);
      _recoveryController.clear();
      try {
        await _authenticate();
      } catch (error) {
        _showError(error);
      }
    });
  }

  Future<bool> _authenticate() async {
    final supported = await widget.authenticator.isDeviceSupported();
    if (!supported) {
      throw StateError('Set up a screen lock on your device to use Wellnote.');
    }
    if (!mounted) return false;
    final authenticated = await widget.authenticator.authenticate(
      AppLocalizations.of(context).unlockReason,
    );
    if (!mounted) return false;
    setState(() {
      _page = authenticated ? _GatePage.unlocked : _GatePage.locked;
      _error = authenticated ? null : AppLocalizations.of(context).unlockFailed;
      _hasUnlocked = _hasUnlocked || authenticated;
      if (authenticated) {
        widget.relocked.value = false;
        widget.unlockRequest.value = null;
      }
    });
    return authenticated;
  }

  Future<void> _runBusy(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } catch (error) {
      if (mounted) setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showError(Object error) {
    if (!mounted) return;
    setState(() {
      _page = _GatePage.error;
      _error = error.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final title = switch (_page) {
      _GatePage.setupRecovery => strings.recoverySetupTitle,
      _GatePage.enterRecovery => strings.recoveryEnterTitle,
      _GatePage.locked => strings.appLockedTitle,
      _GatePage.error => strings.securitySetupFailed,
      _ => 'Wellnote',
    };

    return Stack(
      children: [
        if (_hasUnlocked)
          Offstage(
            offstage: _page != _GatePage.unlocked,
            child: ExcludeSemantics(
              excluding: _page != _GatePage.unlocked,
              child: IgnorePointer(
                ignoring: _page != _GatePage.unlocked,
                child: widget.childBuilder(_store),
              ),
            ),
          ),
        if (_page != _GatePage.unlocked && !widget.relocked.value)
          Positioned.fill(
            child: Scaffold(
              appBar: AppBar(title: Text(title)),
              body: SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(24),
                      child: switch (_page) {
                        _GatePage.loading => const Center(
                          child: CircularProgressIndicator(),
                        ),
                        _GatePage.setupRecovery => _recoverySetup(strings),
                        _GatePage.enterRecovery => _recoveryEntry(
                          strings,
                          onPressed: _restoreFromRecoveryPhrase,
                        ),
                        _GatePage.locked => _locked(strings),
                        _GatePage.error => _errorPage(strings),
                        _GatePage.unlocked => const SizedBox.shrink(),
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _recoverySetup(AppLocalizations strings) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(strings.recoverySetupBody),
      const SizedBox(height: 16),
      SelectableText(
        _recoveryPhrase ?? '',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      const SizedBox(height: 16),
      Text(strings.recoveryPhraseWarning),
      const SizedBox(height: 16),
      TextField(
        controller: _recoveryController,
        decoration: InputDecoration(labelText: strings.recoveryConfirmHint),
        minLines: 2,
        maxLines: 4,
        autocorrect: false,
        enableSuggestions: false,
      ),
      if (_error != null) ...[
        const SizedBox(height: 12),
        Text(
          _error!,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ],
      const SizedBox(height: 16),
      FilledButton(
        onPressed: _busy ? null : _confirmRecoveryPhrase,
        child: Text(strings.recoveryConfirmButton),
      ),
    ],
  );

  Widget _recoveryEntry(
    AppLocalizations strings, {
    required VoidCallback onPressed,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(strings.recoveryRestoreBody),
      const SizedBox(height: 16),
      TextField(
        controller: _recoveryController,
        decoration: InputDecoration(labelText: strings.recoveryPhraseLabel),
        minLines: 2,
        maxLines: 4,
        autocorrect: false,
        enableSuggestions: false,
      ),
      if (_error != null) ...[
        const SizedBox(height: 12),
        Text(
          _error!,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ],
      const SizedBox(height: 16),
      FilledButton(
        onPressed: _busy ? null : onPressed,
        child: Text(strings.recoveryRestoreButton),
      ),
    ],
  );

  Widget _locked(AppLocalizations strings) => Column(
    children: [
      const Icon(Icons.lock_outline, size: 48),
      const SizedBox(height: 16),
      Text(strings.appLockedBody, textAlign: TextAlign.center),
      if (_error != null) ...[
        const SizedBox(height: 12),
        Text(
          _error!,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ],
      const SizedBox(height: 16),
      FilledButton(
        onPressed: _busy
            ? null
            : () => _runBusy(() async {
                await _authenticate();
              }),
        child: Text(strings.unlockButton),
      ),
    ],
  );

  Widget _errorPage(AppLocalizations strings) => Column(
    children: [
      Text(_error ?? strings.securitySetupFailed),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: _busy
            ? null
            : () {
                setState(() {
                  _page = _GatePage.loading;
                  _error = null;
                });
                _initialize();
              },
        child: Text(strings.tryAgain),
      ),
    ],
  );
}
