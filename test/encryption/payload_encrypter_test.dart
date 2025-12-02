import "dart:convert";
import "dart:typed_data";

import "package:basic_utils/basic_utils.dart";
import "package:crypto/crypto.dart" as crypto;
import "package:encrypt/encrypt.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_logger/logger.dart";
import "package:network/encryption/payload_encrypter.dart";
import "package:network/utils/convert_to_string.dart";

import "rsa_keys.dart";

void main() {
  late PayloadEncrypter payloadEncrypter;
  setUpAll(() {
    Logger.setLoggerMock();
    payloadEncrypter = PayloadEncrypter(rsaKey: publicKeyString);
  });

  group("AES Generation Test works", () {
    test("for default length", () {
      final response = payloadEncrypter.generateAESKey();
      expect(response.length, 32);
    });
    test("for a length of 24 Character", () {
      final response = payloadEncrypter.generateAESKey(length: 24);
      expect(response.length, 48);
    });
  });

  group("Nonce Generation Test works", () {
    test("for default length", () {
      final response = payloadEncrypter.generateNonceForTesting();
      expect(response.length, 16);
    });
    test("for a length of 50 Chars", () {
      final response = payloadEncrypter.generateNonceForTesting(length: 50);
      expect(response.length, 50);
    });
  });

  group("Generate Initialization Vector from Nonce", () {
    test("matches the object type", () {
      final randomNonce = payloadEncrypter.generateNonceForTesting();
      final iv = payloadEncrypter.generateIVForTesting(randomNonce);
      expect(iv, isInstanceOf<IV>());
    });
    test("matches the exact Vector", () {
      final String testNonce = "ThisIsARandomStringToTestNonce";
      final base64EncodedStr = base64Encode(testNonce.codeUnits);
      final expectedIV = IV.fromBase64(base64EncodedStr);
      final actualIV = payloadEncrypter.generateIVForTesting(testNonce);
      expect(actualIV, expectedIV);
    });
  });

  group("RSA Key Generation Test", () {
    late PublicKey testKeyPublic;
    setUp(() {
      final pem =
          "-----BEGIN RSA PUBLIC KEY-----\n$publicKeyString\n-----END RSA PUBLIC KEY-----";
      testKeyPublic = CryptoUtils.rsaPublicKeyFromPem(pem);
    });
    test("matches the object type", () {
      final response = payloadEncrypter.rsaKeyForTesting;
      expect(response, isInstanceOf<RSAPublicKey>());
    });
    test("matches the exact key", () {
      final response = payloadEncrypter.rsaKeyForTesting;
      expect(response, testKeyPublic);
    });
  });

  group("Payload Encryption test with AES", () {
    final data = {"id": 111, "name": "Hello", "city": "World!"};

    String newAesKey = "";
    String encryptedDataExpected = "";
    setUpAll(() {
      final crypto.Digest aesDigest = crypto.sha256
          .convert(utf8.encode(payloadEncrypter.unencryptedAESKey));
      final res = convertAesToString(aesDigest.bytes as Uint8List);
      for (int i = 0; i < 32; i++) {
        newAesKey = newAesKey + res[i];
      }
      Key key = Key.fromUtf8(newAesKey);
      final encrypter = Encrypter(AES(key, mode: AESMode.cbc));
      String jsonString = json.encode(data);
      final encrypted =
          encrypter.encrypt(jsonString, iv: payloadEncrypter.ivForTesting);
      encryptedDataExpected = encrypted.base64;
    });

    test("works as expected for data", () {
      expect(payloadEncrypter.encryptPayloadMapForTesting(payload: data),
          encryptedDataExpected);
    });

    test("encrypts payload in expected format", () {
      final encryptedPayload =
          "${payloadEncrypter.hexNonceForTesting}.$encryptedDataExpected";
      expect(
          payloadEncrypter.encryptedPayload(payload: data), encryptedPayload);
    });
  });

  group("RSA Public Key", () {
    test("encrypts AES Key in expected data type", () {
      expect(payloadEncrypter.encryptedAESKey, isInstanceOf<String>());
    });
    test("encrypts AES Key in BASE64 format", () {
      RegExp regEx = RegExp(
          r"^([A-Za-z0-9+/]{4})*([A-Za-z0-9+/]{3}=|[A-Za-z0-9+/]{2}==)?$");
      final result = regEx.hasMatch(payloadEncrypter.encryptedAESKey);

      expect(result, true);
    });
  });
}
