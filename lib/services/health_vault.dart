import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:bip39/bip39.dart' as bip39;
import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract interface class VaultKeyStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
}

class PlatformVaultKeyStorage implements VaultKeyStorage {
  PlatformVaultKeyStorage({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);
}

class VaultRecoveryRequired implements Exception {
  const VaultRecoveryRequired();

  @override
  String toString() => 'Enter the recovery phrase to restore access.';
}

class HealthVault {
  HealthVault({VaultKeyStorage? keyStorage})
    : _keyStorage = keyStorage ?? PlatformVaultKeyStorage();

  static const _keyName = 'wellnote.data-key.v1';
  static const _recoveryConfirmedName = 'wellnote.recovery-confirmed.v1';
  static const encryptedFormat = 'wellnote.encrypted.v1';
  static const _backupFormat = 'wellnote.backup.v1';

  static final _cipher = AesGcm.with256bits();
  final VaultKeyStorage _keyStorage;
  List<int>? _keyBytes;

  bool get isOpen => _keyBytes != null;

  Future<void> initialize({required bool encryptedDataExists}) async {
    final storedKey = await _keyStorage.read(_keyName);
    if (storedKey == null) {
      if (encryptedDataExists) throw const VaultRecoveryRequired();
      final random = Random.secure();
      final key = List<int>.generate(32, (_) => random.nextInt(256));
      await _keyStorage.write(_keyName, base64Encode(key));
      _keyBytes = key;
      return;
    }

    final key = base64Decode(storedKey);
    if (key.length != 32) {
      throw const FormatException('The secure data key is invalid.');
    }
    _keyBytes = key;
  }

  Future<void> recover(String mnemonic) async {
    final normalized = mnemonic
        .trim()
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .join(' ');
    if (!bip39.validateMnemonic(normalized)) {
      throw const FormatException('The recovery phrase is invalid.');
    }
    final key = _hexToBytes(bip39.mnemonicToEntropy(normalized));
    if (key.length != 32) {
      throw const FormatException('The recovery phrase has an invalid length.');
    }
    await _keyStorage.write(_keyName, base64Encode(key));
    _keyBytes = key;
  }

  Future<String> recoveryPhrase() async {
    final key = _requireKey();
    return bip39.entropyToMnemonic(_bytesToHex(key));
  }

  Future<bool> isRecoveryConfirmed() async =>
      await _keyStorage.read(_recoveryConfirmedName) == 'true';

  Future<void> confirmRecoveryPhrase(String enteredPhrase) async {
    final expected = (await recoveryPhrase()).toLowerCase();
    final entered = enteredPhrase
        .trim()
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .join(' ');
    if (entered != expected) {
      throw const FormatException('The recovery phrase does not match.');
    }
    await _keyStorage.write(_recoveryConfirmedName, 'true');
  }

  Future<String> encrypt(String plaintext, {required String context}) async {
    final nonce = _secureRandomBytes(12);
    final secretBox = await _cipher.encrypt(
      utf8.encode(plaintext),
      secretKey: SecretKey(_requireKey()),
      nonce: nonce,
      aad: utf8.encode(context),
    );
    return jsonEncode({
      'format': encryptedFormat,
      'nonce': base64Encode(secretBox.nonce),
      'cipherText': base64Encode(secretBox.cipherText),
      'mac': base64Encode(secretBox.mac.bytes),
    });
  }

  Future<String> decrypt(String value, {required String context}) async {
    final record = jsonDecode(value);
    if (record is! Map<String, dynamic> ||
        record['format'] != encryptedFormat ||
        record['nonce'] is! String ||
        record['cipherText'] is! String ||
        record['mac'] is! String) {
      throw const FormatException('The encrypted health data is invalid.');
    }
    final box = SecretBox(
      base64Decode(record['cipherText'] as String),
      nonce: base64Decode(record['nonce'] as String),
      mac: Mac(base64Decode(record['mac'] as String)),
    );
    final clearBytes = await _cipher.decrypt(
      box,
      secretKey: SecretKey(_requireKey()),
      aad: utf8.encode(context),
    );
    return utf8.decode(clearBytes);
  }

  static bool isEncrypted(String value) {
    try {
      final decoded = jsonDecode(value);
      return decoded is Map<String, dynamic> &&
          decoded['format'] == encryptedFormat;
    } on FormatException {
      return false;
    }
  }

  Future<Uint8List> encryptBackup(String plaintext) async {
    final record = await _encryptWithKey(
      plaintext,
      _requireKey(),
      context: _backupFormat,
    );
    return Uint8List.fromList(utf8.encode(jsonEncode(record)));
  }

  static Future<String> decryptBackup(List<int> bytes, String mnemonic) async {
    final normalized = mnemonic
        .trim()
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .join(' ');
    if (!bip39.validateMnemonic(normalized)) {
      throw const FormatException('The recovery phrase is invalid.');
    }
    final key = _hexToBytes(bip39.mnemonicToEntropy(normalized));
    if (key.length != 32) {
      throw const FormatException('The recovery phrase has an invalid length.');
    }
    final record = jsonDecode(utf8.decode(bytes));
    if (record is! Map<String, dynamic> || record['format'] != _backupFormat) {
      throw const FormatException('This is not a Wellnote encrypted backup.');
    }
    return _decryptWithKey(record, key, context: _backupFormat);
  }

  List<int> _requireKey() {
    final key = _keyBytes;
    if (key == null) throw StateError('The health-data vault is not open.');
    return key;
  }

  static Future<Map<String, Object>> _encryptWithKey(
    String plaintext,
    List<int> key, {
    required String context,
  }) async {
    final secretBox = await _cipher.encrypt(
      utf8.encode(plaintext),
      secretKey: SecretKey(key),
      nonce: _secureRandomBytes(12),
      aad: utf8.encode(context),
    );
    return {
      'format': _backupFormat,
      'nonce': base64Encode(secretBox.nonce),
      'cipherText': base64Encode(secretBox.cipherText),
      'mac': base64Encode(secretBox.mac.bytes),
    };
  }

  static Future<String> _decryptWithKey(
    Map<String, dynamic> record,
    List<int> key, {
    required String context,
  }) async {
    if (record['nonce'] is! String ||
        record['cipherText'] is! String ||
        record['mac'] is! String) {
      throw const FormatException('The encrypted backup is invalid.');
    }
    final secretBox = SecretBox(
      base64Decode(record['cipherText'] as String),
      nonce: base64Decode(record['nonce'] as String),
      mac: Mac(base64Decode(record['mac'] as String)),
    );
    try {
      return utf8.decode(
        await _cipher.decrypt(
          secretBox,
          secretKey: SecretKey(key),
          aad: utf8.encode(context),
        ),
      );
    } on SecretBoxAuthenticationError {
      throw const FormatException(
        'The recovery phrase is incorrect or the backup was changed.',
      );
    }
  }

  static List<int> _secureRandomBytes(int length) {
    final random = Random.secure();
    return List<int>.generate(length, (_) => random.nextInt(256));
  }

  static List<int> _hexToBytes(String hex) => [
    for (var index = 0; index < hex.length; index += 2)
      int.parse(hex.substring(index, index + 2), radix: 16),
  ];

  static String _bytesToHex(List<int> bytes) =>
      bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
}
