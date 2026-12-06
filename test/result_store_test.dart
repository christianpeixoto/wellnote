import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wellnote/models/lab_result.dart';
import 'package:wellnote/services/health_vault.dart';
import 'package:wellnote/services/result_store.dart';

import 'support/memory_vault_key_storage.dart';

void main() {
  late MemoryVaultKeyStorage keyStorage;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    keyStorage = MemoryVaultKeyStorage();
  });

  test('migrates existing results to the default profile', () async {
    SharedPreferences.setMockInitialValues({
      'wellnote.results.v1':
          '[{"date":"2026-01-02","marker":"Test","value":"1"}]',
    });
    final store = ResultStore(vault: HealthVault(keyStorage: keyStorage));

    final state = await store.loadProfileState();

    expect(state.selectedProfile.name, 'My profile');
    expect(await store.load(state.selectedProfileId), hasLength(1));
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('wellnote.results.v1'), isNull);
    final encrypted = preferences.getString(
      'wellnote.profile.${state.selectedProfileId}.results.v1',
    )!;
    expect(HealthVault.isEncrypted(encrypted), isTrue);
    expect(encrypted, isNot(contains('"marker":"Test"')));
  });

  test('keeps records and clearing scoped to the selected profile', () async {
    final store = ResultStore(vault: HealthVault(keyStorage: keyStorage));
    final firstState = await store.loadProfileState();
    final firstProfile = firstState.selectedProfile;
    final secondProfile = await store.createProfile('Child');
    final result = LabResult(
      date: DateTime(2026, 1, 2),
      marker: 'Test',
      value: '1',
    );

    await store.importResults(firstProfile.id, [result]);
    expect(await store.load(secondProfile.id), isEmpty);
    await store.add(secondProfile.id, result);
    expect(await store.load(firstProfile.id), hasLength(1));
    expect(await store.load(secondProfile.id), hasLength(1));

    await store.clear(firstProfile.id);
    expect(await store.load(firstProfile.id), isEmpty);
    expect(await store.load(secondProfile.id), hasLength(1));
  });

  test('merges later imports and skips matching results', () async {
    final store = ResultStore(vault: HealthVault(keyStorage: keyStorage));
    final profileId = (await store.loadProfileState()).selectedProfileId;
    final existing = LabResult(
      date: DateTime(2026, 1, 2),
      marker: 'Glucose',
      value: '92',
      unit: 'mg/dL',
    );
    final additional = LabResult(
      date: DateTime(2026, 2, 2),
      marker: 'Glucose',
      value: '95',
      unit: 'mg/dL',
    );

    await store.importResults(profileId, [existing]);
    final summary = await store.importResults(profileId, [
      existing,
      additional,
    ]);

    expect(summary.added, 1);
    expect(summary.duplicates, 1);
    expect(await store.load(profileId), hasLength(2));
  });

  test(
    'restores encrypted backups by merging profiles and unique results',
    () async {
      final sourceVault = HealthVault(keyStorage: keyStorage);
      final source = ResultStore(vault: sourceVault);
      final sourceProfile = (await source.loadProfileState()).selectedProfile;
      final result = LabResult(
        date: DateTime(2026, 1, 2),
        marker: 'Test',
        value: '1',
      );
      await source.add(sourceProfile.id, result);
      final phrase = await sourceVault.recoveryPhrase();
      final backup = await source.createEncryptedBackup();

      SharedPreferences.setMockInitialValues({});
      final destination = ResultStore(
        vault: HealthVault(keyStorage: MemoryVaultKeyStorage()),
      );
      final restore = await destination.restoreEncryptedBackup(backup, phrase);
      final state = await destination.loadProfileState();
      final restoredProfile = state.profiles.singleWhere(
        (profile) => profile.id == sourceProfile.id,
      );

      expect(restore.added, 1);
      expect(restore.duplicates, 0);
      final restored = await destination.load(restoredProfile.id);
      expect(restored, hasLength(1));
      expect(restored.single.marker, result.marker);
      expect(restored.single.value, result.value);
      expect(restored.single.date, result.date);
      final secondRestore = await destination.restoreEncryptedBackup(
        backup,
        phrase,
      );
      expect(secondRestore.added, 0);
      expect(secondRestore.duplicates, 1);
    },
  );
}
