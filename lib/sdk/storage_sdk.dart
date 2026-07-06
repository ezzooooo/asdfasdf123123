import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageSdk {
  static final StorageSdk _instance = StorageSdk._();

  factory StorageSdk() => _instance;

  StorageSdk._();

  FlutterSecureStorage storage = const FlutterSecureStorage();

  static Future<void> removeAll() async {
    await _instance.storage.deleteAll();
  }

  static Future<void> remove(String key) async {
    await _instance.storage.delete(key: key);
  }

  static Future<void> put({required String key, required String? value}) async {
    await _instance.storage.write(key: key, value: value);
  }

  static Future<String?> get(String key) async {
    if (await contains(key)) {
      final String? value = await _instance.storage.read(key: key);

      return value;
    }

    return null;
  }

  static Future<bool> contains(String key) async {
    final value = await _instance.storage.read(key: key);
    if (value == null || value.isEmpty) {
      return false;
    }
    return true;
  }
}
