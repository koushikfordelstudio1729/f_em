import 'dart:convert';
import 'dart:math';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// Removed unused import

class EncryptionHelper {
  static const String _encryptionKeyKey = 'encryption_key';
  static const String _encryptionIvKey = 'encryption_iv';
  final FlutterSecureStorage _secureStorage;

  EncryptionHelper(this._secureStorage);

  /// Generate a random encryption key and IV
  Future<void> generateEncryptionKeyIfNeeded() async {
    final hasKey = await _secureStorage.containsKey(key: _encryptionKeyKey);
    if (!hasKey) {
      final random = Random.secure();
      final keyBytes = List<int>.generate(32, (_) => random.nextInt(256));
      final ivBytes = List<int>.generate(16, (_) => random.nextInt(256));

      final keyBase64 = base64Encode(keyBytes);
      final ivBase64 = base64Encode(ivBytes);

      await _secureStorage.write(key: _encryptionKeyKey, value: keyBase64);
      await _secureStorage.write(key: _encryptionIvKey, value: ivBase64);
    }
  }

  /// Get the encryption key and IV from secure storage
  Future<Map<String, dynamic>> _getEncryptionKey() async {
    final keyBase64 = await _secureStorage.read(key: _encryptionKeyKey);
    final ivBase64 = await _secureStorage.read(key: _encryptionIvKey);

    if (keyBase64 == null || ivBase64 == null) {
      throw Exception(
          'Encryption key not found. Please call generateEncryptionKeyIfNeeded first.');
    }

    final keyBytes = base64Decode(keyBase64);
    final ivBytes = base64Decode(ivBase64);

    return {
      'key': encrypt.Key(keyBytes),
      'iv': encrypt.IV(ivBytes),
    };
  }

  /// Encrypt a string value
  Future<String> encryptData(String plainText) async {
    await generateEncryptionKeyIfNeeded();
    final keyData = await _getEncryptionKey();
    final encrypter = encrypt.Encrypter(
        encrypt.AES(keyData['key']!, mode: encrypt.AESMode.cbc));
    final encrypted =
        encrypter.encrypt(plainText, iv: keyData['iv'] as encrypt.IV);
    return encrypted.base64;
  }

  /// Decrypt an encrypted string value
  Future<String> decryptData(String encryptedBase64) async {
    final keyData = await _getEncryptionKey();
    final encrypter = encrypt.Encrypter(
        encrypt.AES(keyData['key']!, mode: encrypt.AESMode.cbc));
    final encrypted = encrypt.Encrypted.fromBase64(encryptedBase64);
    return encrypter.decrypt(encrypted, iv: keyData['iv'] as encrypt.IV);
  }
}
