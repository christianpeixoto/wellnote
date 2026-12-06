import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/lab_result.dart';
import '../models/profile.dart';
import 'health_vault.dart';

class ImportSummary {
  const ImportSummary({required this.added, required this.duplicates});

  final int added;
  final int duplicates;
}

class ResultStore {
  static const _legacyStorageKey = 'wellnote.results.v1';
  static const _profilesKey = 'wellnote.profiles.v1';
  static const _selectedProfileKey = 'wellnote.selected-profile.v1';

  ResultStore({HealthVault? vault}) : _vault = vault ?? HealthVault();

  final HealthVault _vault;
  Future<void>? _preparation;
  Future<void>? _initialization;
  bool _prepared = false;
  bool _initialized = false;

  Future<void> prepare() async {
    if (_prepared) return;
    final pending = _preparation;
    if (pending != null) return pending;
    final preparation = _prepare();
    _preparation = preparation;
    try {
      await preparation;
      _prepared = true;
    } catch (_) {
      _preparation = null;
      rethrow;
    }
  }

  Future<void> initialize() async {
    await prepare();
    if (_initialized) return;
    final pending = _initialization;
    if (pending != null) return pending;
    final initialization = _migrateLegacyData();
    _initialization = initialization;
    try {
      await initialization;
      _initialized = true;
    } catch (_) {
      _initialization = null;
      rethrow;
    }
  }

  Future<void> _prepare() async {
    final preferences = await SharedPreferences.getInstance();
    final containsEncryptedData = preferences.getKeys().any((key) {
      final value = preferences.get(key);
      return value is String && HealthVault.isEncrypted(value);
    });
    await _vault.initialize(encryptedDataExists: containsEncryptedData);
  }

  Future<void> _migrateLegacyData() async {
    final preferences = await SharedPreferences.getInstance();
    final storedProfiles = preferences.getString(_profilesKey);
    final profiles = storedProfiles == null
        ? null
        : _decodeProfiles(
            HealthVault.isEncrypted(storedProfiles)
                ? await _vault.decrypt(storedProfiles, context: _profilesKey)
                : storedProfiles,
          );
    if (profiles != null && profiles.isEmpty) {
      throw const FormatException('At least one saved profile is required.');
    }
    final legacyResults = preferences.getString(_legacyStorageKey);

    if (profiles == null && legacyResults != null) {
      final profile = Profile(id: _newId(), name: 'My profile');
      await _writeProfileResults(preferences, profile.id, legacyResults);
      await _writeProfiles(preferences, [profile]);
      final saved = await preferences.setString(
        _selectedProfileKey,
        profile.id,
      );
      if (!saved) throw StateError('The selected profile could not be saved.');
      await preferences.remove(_legacyStorageKey);
    } else if (profiles != null && legacyResults != null) {
      final firstProfile = profiles.first;
      final existingResults = preferences.getString(
        _resultsKey(firstProfile.id),
      );
      if (existingResults == null) {
        await _writeProfileResults(preferences, firstProfile.id, legacyResults);
      } else {
        await _readDecrypted(preferences, _resultsKey(firstProfile.id));
      }
      await preferences.remove(_legacyStorageKey);
    }

    final resultKeys = preferences.getKeys().where(
      (key) =>
          key.startsWith('wellnote.profile.') && key.endsWith('.results.v1'),
    );
    for (final key in resultKeys) {
      final raw = preferences.getString(key);
      if (raw != null && !HealthVault.isEncrypted(raw)) {
        await _writeEncrypted(preferences, key, raw);
      }
    }

    if (storedProfiles != null && !HealthVault.isEncrypted(storedProfiles)) {
      await _writeProfiles(preferences, profiles!);
    }
  }

  Future<ProfileState> loadProfileState() async {
    await initialize();
    final preferences = await SharedPreferences.getInstance();
    var rawProfiles = preferences.getString(_profilesKey);
    if (rawProfiles == null) {
      final profile = Profile(id: _newId(), name: 'My profile');
      final legacyResults = preferences.getString(_legacyStorageKey);
      if (legacyResults != null) {
        await _writeProfileResults(preferences, profile.id, legacyResults);
      }
      await _writeProfiles(preferences, [profile]);
      final saved = await preferences.setString(
        _selectedProfileKey,
        profile.id,
      );
      if (!saved) throw StateError('The selected profile could not be saved.');
      if (legacyResults != null) {
        await preferences.remove(_legacyStorageKey);
      }
      return ProfileState(profiles: [profile], selectedProfileId: profile.id);
    }

    rawProfiles = await _readDecrypted(preferences, _profilesKey);
    final profiles = _decodeProfiles(rawProfiles!);
    if (profiles.isEmpty) {
      throw const FormatException('At least one saved profile is required.');
    }

    final legacyResults = preferences.getString(_legacyStorageKey);
    if (legacyResults != null) {
      final firstProfile = profiles.first;
      final profileKey = _resultsKey(firstProfile.id);
      if (preferences.getString(profileKey) == null) {
        await _writeProfileResults(preferences, firstProfile.id, legacyResults);
      }
      await preferences.remove(_legacyStorageKey);
    }

    final storedSelectedId = preferences.getString(_selectedProfileKey);
    final selectedId = profiles.any((profile) => profile.id == storedSelectedId)
        ? storedSelectedId!
        : profiles.first.id;
    if (selectedId != storedSelectedId) {
      final saved = await preferences.setString(
        _selectedProfileKey,
        selectedId,
      );
      if (!saved) throw StateError('The selected profile could not be saved.');
    }
    return ProfileState(profiles: profiles, selectedProfileId: selectedId);
  }

  Future<Profile> createProfile(String name) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError.value(name, 'name', 'A profile name is required.');
    }
    final preferences = await SharedPreferences.getInstance();
    final state = await loadProfileState();
    final profile = Profile(id: _newId(), name: trimmedName);
    await _writeProfiles(preferences, [...state.profiles, profile]);
    return profile;
  }

  Future<void> selectProfile(String profileId) async {
    final state = await loadProfileState();
    if (!state.profiles.any((profile) => profile.id == profileId)) {
      throw ArgumentError.value(profileId, 'profileId', 'Profile not found.');
    }
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(_selectedProfileKey, profileId);
    if (!saved) throw StateError('The selected profile could not be saved.');
  }

  Future<List<LabResult>> load(String profileId) async {
    final state = await loadProfileState();
    _requireProfile(state, profileId);
    final preferences = await SharedPreferences.getInstance();
    final raw = await _readDecrypted(preferences, _resultsKey(profileId));
    if (raw == null) return [];

    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      throw const FormatException('Saved health data is not a result list.');
    }

    return decoded.map((entry) {
      if (entry is! Map<String, dynamic>) {
        throw const FormatException('A saved result has an invalid format.');
      }
      return LabResult.fromJson(entry);
    }).toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<ImportSummary> importResults(
    String profileId,
    List<LabResult> incoming,
  ) async {
    final current = await load(profileId);
    final identities = current.map((result) => result.identityKey).toSet();
    var duplicates = 0;
    for (final result in incoming) {
      if (!identities.add(result.identityKey)) {
        duplicates++;
        continue;
      }
      current.add(result);
    }

    if (current.length != identities.length) {
      throw StateError('The imported results could not be reconciled.');
    }
    await _save(profileId, current);
    return ImportSummary(
      added: incoming.length - duplicates,
      duplicates: duplicates,
    );
  }

  Future<void> add(String profileId, LabResult result) async {
    final current = await load(profileId);
    if (current.any((item) => item.identityKey == result.identityKey)) {
      throw StateError('This result is already saved.');
    }
    current.add(result);
    await _save(profileId, current);
  }

  Future<void> clear(String profileId) async {
    final state = await loadProfileState();
    _requireProfile(state, profileId);
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_resultsKey(profileId));
  }

  Future<void> _save(String profileId, List<LabResult> results) async {
    results.sort((a, b) => b.date.compareTo(a.date));
    final preferences = await SharedPreferences.getInstance();
    await _writeEncrypted(
      preferences,
      _resultsKey(profileId),
      jsonEncode(results.map((result) => result.toJson()).toList()),
    );
  }

  Future<Uint8List> createEncryptedBackup() async {
    final state = await loadProfileState();
    final profiles = <Map<String, Object?>>[];
    for (final profile in state.profiles) {
      profiles.add({
        'profile': profile.toJson(),
        'results': (await load(profile.id))
            .map((result) => result.toJson())
            .toList(),
      });
    }
    return _vault.encryptBackup(
      jsonEncode({'version': 1, 'profiles': profiles}),
    );
  }

  Future<ImportSummary> restoreEncryptedBackup(
    List<int> bytes,
    String recoveryPhrase,
  ) async {
    final plaintext = await HealthVault.decryptBackup(bytes, recoveryPhrase);
    final decoded = jsonDecode(plaintext);
    if (decoded is! Map<String, dynamic> ||
        decoded['version'] != 1 ||
        decoded['profiles'] is! List) {
      throw const FormatException(
        'The encrypted backup has an invalid format.',
      );
    }

    final state = await loadProfileState();
    final existingById = {
      for (final profile in state.profiles) profile.id: profile,
    };
    var addedResults = 0;
    var duplicateResults = 0;
    final incomingProfiles = decoded['profiles'] as List;

    for (final entry in incomingProfiles) {
      if (entry is! Map<String, dynamic> ||
          entry['profile'] is! Map<String, dynamic> ||
          entry['results'] is! List) {
        throw const FormatException('A backup profile has an invalid format.');
      }
      final backupProfile = Profile.fromJson(
        entry['profile'] as Map<String, dynamic>,
      );
      final isNewProfile = !existingById.containsKey(backupProfile.id);
      final profile = existingById.putIfAbsent(
        backupProfile.id,
        () => backupProfile,
      );
      if (isNewProfile) {
        await _writeProfiles(
          await SharedPreferences.getInstance(),
          existingById.values.toList(),
        );
      }
      final current = await load(profile.id);
      final identities = current.map((result) => result.identityKey).toSet();
      for (final resultJson in entry['results'] as List) {
        if (resultJson is! Map<String, dynamic>) {
          throw const FormatException('A backup result has an invalid format.');
        }
        final result = LabResult.fromJson(resultJson);
        if (identities.add(result.identityKey)) {
          current.add(result);
          addedResults++;
        } else {
          duplicateResults++;
        }
      }
      if (current.isNotEmpty) await _save(profile.id, current);
    }

    await _writeProfiles(
      await SharedPreferences.getInstance(),
      existingById.values.toList(),
    );
    return ImportSummary(added: addedResults, duplicates: duplicateResults);
  }

  static String _resultsKey(String profileId) =>
      'wellnote.profile.$profileId.results.v1';

  static String _newId() {
    final random = Random.secure();
    return List.generate(
      32,
      (_) => random.nextInt(16).toRadixString(16),
    ).join();
  }

  Future<void> _writeProfiles(
    SharedPreferences preferences,
    List<Profile> profiles,
  ) async {
    await _writeEncrypted(
      preferences,
      _profilesKey,
      jsonEncode(profiles.map((profile) => profile.toJson()).toList()),
    );
  }

  Future<void> _writeProfileResults(
    SharedPreferences preferences,
    String profileId,
    String value,
  ) async {
    await _writeEncrypted(preferences, _resultsKey(profileId), value);
  }

  Future<String?> _readDecrypted(
    SharedPreferences preferences,
    String key,
  ) async {
    final value = preferences.getString(key);
    if (value == null || !HealthVault.isEncrypted(value)) return value;
    return _vault.decrypt(value, context: key);
  }

  Future<void> _writeEncrypted(
    SharedPreferences preferences,
    String key,
    String plaintext,
  ) async {
    final encrypted = await _vault.encrypt(plaintext, context: key);
    final saved = await preferences.setString(key, encrypted);
    if (!saved) {
      throw StateError('The encrypted health data could not be saved.');
    }
  }

  List<Profile> _decodeProfiles(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      throw const FormatException('Saved profiles are not a profile list.');
    }
    return decoded.map((entry) {
      if (entry is! Map<String, dynamic>) {
        throw const FormatException('A saved profile has an invalid format.');
      }
      return Profile.fromJson(entry);
    }).toList();
  }

  void _requireProfile(ProfileState state, String profileId) {
    if (!state.profiles.any((profile) => profile.id == profileId)) {
      throw ArgumentError.value(profileId, 'profileId', 'Profile not found.');
    }
  }
}
