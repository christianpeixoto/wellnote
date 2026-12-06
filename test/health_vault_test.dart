import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wellnote/services/health_vault.dart';
import 'package:wellnote/services/result_store.dart';

import 'support/memory_vault_key_storage.dart';

void main() {
  test('encrypts values with authenticated context', () async {
    final vault = HealthVault(keyStorage: MemoryVaultKeyStorage());
    await vault.initialize(encryptedDataExists: false);
    const plaintext = 'sensitive lab result';
    final encrypted = await vault.encrypt(
      plaintext,
      context: 'profile-results',
    );

    expect(HealthVault.isEncrypted(encrypted), isTrue);
    expect(encrypted, isNot(contains(plaintext)));
    expect(
      await vault.decrypt(encrypted, context: 'profile-results'),
      plaintext,
    );
    await expectLater(
      vault.decrypt(encrypted, context: 'another-profile'),
      throwsA(isA<SecretBoxAuthenticationError>()),
    );
  });

  test(
    'recovery phrase reopens the key and rejects tampered backup data',
    () async {
      final originalStorage = MemoryVaultKeyStorage();
      final originalVault = HealthVault(keyStorage: originalStorage);
      await originalVault.initialize(encryptedDataExists: false);
      final phrase = await originalVault.recoveryPhrase();
      final backup = await originalVault.encryptBackup('backup contents');

      final recoveredVault = HealthVault(keyStorage: MemoryVaultKeyStorage());
      await expectLater(
        recoveredVault.initialize(encryptedDataExists: true),
        throwsA(isA<VaultRecoveryRequired>()),
      );
      await recoveredVault.recover(phrase);
      await recoveredVault.initialize(encryptedDataExists: true);
      expect(
        await HealthVault.decryptBackup(backup, phrase),
        'backup contents',
      );

      final tampered = utf8.encode(
        utf8.decode(backup).replaceFirst('"mac"', '"macx"'),
      );
      await expectLater(
        HealthVault.decryptBackup(tampered, phrase),
        throwsA(isA<FormatException>()),
      );
    },
  );

  test('migrates all legacy health fields before removing plaintext', () async {
    SharedPreferences.setMockInitialValues({
      'wellnote.profiles.v1': '[{"id":"p1","name":"Child"}]',
      'wellnote.selected-profile.v1': 'p1',
      'wellnote.profile.p1.results.v1':
          '[{"date":"2026-01-02","marker":"Test","value":"1"}]',
      'wellnote.results.v1':
          '[{"date":"2025-01-02","marker":"Legacy","value":"2"}]',
    });
    final store = ResultStore(
      vault: HealthVault(keyStorage: MemoryVaultKeyStorage()),
    );
    await store.initialize();

    final preferences = await SharedPreferences.getInstance();
    expect(
      HealthVault.isEncrypted(preferences.getString('wellnote.profiles.v1')!),
      isTrue,
    );
    expect(
      HealthVault.isEncrypted(
        preferences.getString('wellnote.profile.p1.results.v1')!,
      ),
      isTrue,
    );
    expect(preferences.getString('wellnote.results.v1'), isNull);
    final state = await store.loadProfileState();
    expect(state.selectedProfile.name, 'Child');
    expect(await store.load('p1'), hasLength(1));
  });

  test(
    'keeps existing plaintext intact until the recovery phrase is confirmed',
    () async {
      SharedPreferences.setMockInitialValues({
        'wellnote.profiles.v1': '[{"id":"p1","name":"Child"}]',
        'wellnote.profile.p1.results.v1':
            '[{"date":"2026-01-02","marker":"Test","value":"1"}]',
      });
      final vault = HealthVault(keyStorage: MemoryVaultKeyStorage());
      final store = ResultStore(vault: vault);
      await store.prepare();

      final preferences = await SharedPreferences.getInstance();
      expect(
        preferences.getString('wellnote.profiles.v1'),
        '[{"id":"p1","name":"Child"}]',
      );
      final phrase = await vault.recoveryPhrase();
      await vault.confirmRecoveryPhrase(phrase);
      await store.initialize();

      expect(
        HealthVault.isEncrypted(preferences.getString('wellnote.profiles.v1')!),
        isTrue,
      );
      expect(
        HealthVault.isEncrypted(
          preferences.getString('wellnote.profile.p1.results.v1')!,
        ),
        isTrue,
      );
    },
  );

  test('resumes a partially completed storage migration', () async {
    final vault = HealthVault(keyStorage: MemoryVaultKeyStorage());
    await vault.initialize(encryptedDataExists: false);
    final encryptedResults = await vault.encrypt(
      '[{"date":"2026-01-02","marker":"Test","value":"1"}]',
      context: 'wellnote.profile.p1.results.v1',
    );
    SharedPreferences.setMockInitialValues({
      'wellnote.profiles.v1': '[{"id":"p1","name":"Child"}]',
      'wellnote.selected-profile.v1': 'p1',
      'wellnote.profile.p1.results.v1': encryptedResults,
    });
    final store = ResultStore(vault: vault);

    await store.initialize();

    final preferences = await SharedPreferences.getInstance();
    expect(
      HealthVault.isEncrypted(preferences.getString('wellnote.profiles.v1')!),
      isTrue,
    );
    expect(await store.load('p1'), hasLength(1));
  });
}
