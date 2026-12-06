import 'package:wellnote/services/health_vault.dart';

class MemoryVaultKeyStorage implements VaultKeyStorage {
  final Map<String, String> values = {};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }
}
