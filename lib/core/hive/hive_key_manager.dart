import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'dart:typed_data';

class HiveKeyManager {
  static const _keyName = 'hive_encryption_key';
  static final _storage = const FlutterSecureStorage();

  static Future<Uint8List> getEncryptionKey() async {
    String? encodedKey = await _storage.read(key: _keyName);

    if (encodedKey == null) {
      final key = Hive.generateSecureKey();
      await _storage.write(key: _keyName, value: base64UrlEncode(key));
      return Uint8List.fromList(key);
    }

    return base64Url.decode(encodedKey);
  }

  static Future<void> clearAll() async {
    await Hive.close();
    await _storage.delete(key: _keyName);
    await Hive.deleteFromDisk();
  }
}
