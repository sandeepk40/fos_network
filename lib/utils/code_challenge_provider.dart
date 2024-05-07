import "dart:convert";
import "dart:math";

import "package:crypto/crypto.dart";
import "package:flutter/cupertino.dart";
import "package:storage/storage_manager.dart";

import "../assets/constants.dart";

class CodeChallengeProvider {
  static CodeChallengeProvider? _instance;
  final String _codeChallengeMethod = "S256";
  final int _codeLength = 50;
  Storage? storage;

  CodeChallengeProvider._(Storage this.storage);

  static Future<CodeChallengeProvider> getInstance(Storage storage) async {
    if (_instance == null) {
      _instance = CodeChallengeProvider._(storage);
      List<String>? generatedValues = await _instance!._generateSha256();
      await _instance?._saveGeneratedDataToLocalStorage(
          generatedValues[0], generatedValues[1]);
    }
    return _instance!;
  }

  Future<List<String>> _generateSha256() async {
    var randomGeneratedString = _generateRandomString();
    var codeChallenge = _calculateSHA256(randomGeneratedString);
    return [codeChallenge, randomGeneratedString];
  }

  Future<void> _saveGeneratedDataToLocalStorage(
      String codeChallenge, String randomGeneratedString) async {
    await storage?.setItem(key: codeChallengeKey, value: codeChallenge);
    await storage?.setItem(key: codeVerifierKey, value: randomGeneratedString);
  }

  String _generateRandomString() {
    var random = Random.secure();
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    return List.generate(
        _codeLength, (index) => chars[random.nextInt(chars.length)]).join();
  }

  String _calculateSHA256(String input) {
    var bytes = utf8.encode(input); // Encode the string to bytes
    var digest = sha256.convert(bytes); // Calculate the SHA-256 hash
    return digest
        .toString(); // length of this generated string will always be 64, no matter the _codeLength we specify
  }

  Future<String?> get codeChallenge async {
    String? codeChallenge =
        await storage?.getItem(key: codeChallengeKey) as String?;
    return codeChallenge;
  }

  Future<String?> get randomGeneratedString async {
    String? generatedString =
        await storage?.getItem(key: codeVerifierKey) as String?;
    return generatedString;
  }

  String get codeChallengeMethod => _codeChallengeMethod;

  static void destroyInstance() => _instance = null;

  @visibleForTesting
  String generateRandomString() => _generateRandomString();

  @visibleForTesting
  String calculateSHA256(String input) => _calculateSHA256(input);

  @visibleForTesting
  int getCodeLength() => _codeLength;

  @visibleForTesting
  Future<List<String>> generateSha256() => _generateSha256();

  @visibleForTesting
  Future<void> saveGeneratedDataToLocalStorage(
          String codeChallenge, String randomGeneratedString) =>
      _saveGeneratedDataToLocalStorage(codeChallenge, randomGeneratedString);
}
