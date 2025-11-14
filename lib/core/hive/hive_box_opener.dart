import 'package:hive/hive.dart';
import 'dart:typed_data';

class HiveBoxOpener {
  static late Uint8List encryptionKey;

  static Future<Box<T>> openEncryptedBox<T>(String boxName) {
    return Hive.openBox<T>(
      boxName,
      encryptionCipher: HiveAesCipher(encryptionKey),
    );
  }
}
