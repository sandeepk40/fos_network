import "dart:async";

import "package:flutter_test/flutter_test.dart";
import "package:fos_logger/logger.dart";
import "package:network/encryption/payload_decrypter.dart";
import "package:network/encryption/payload_encrypter.dart";

import "rsa_keys.dart";

void main() {
  late PayloadEncrypter payloadEncrypter;
  late PayloadDecrypter payloadDecrypter;
  setUpAll(() {
    Logger.setLoggerMock();
    payloadEncrypter = PayloadEncrypter(rsaKey: publicKeyString);
    payloadDecrypter =
        PayloadDecrypter(aesKey: payloadEncrypter.unencryptedAESKey);
  });

  test("test encryption and decryption logic works as expected", () {
    final data = {"id": 111, "name": "Hello", "city": "World!"};
    final encryptedData = payloadEncrypter.encryptedPayload(payload: data);
    final decryptedData =
        payloadDecrypter.decryptPayload(payload: encryptedData);
    expect(decryptedData, data);
  });

  test("test async decryption logic works as expected", () async {
    //given
    final data = {"id": 111, "name": "Hello", "city": "World!"};
    final encryptedData = payloadEncrypter.encryptedPayload(payload: data);
    Completer completer = Completer();
    Map<dynamic, dynamic> decryptedData = {};

    //when
    payloadDecrypter.decryptPayload(
        payload: encryptedData,
        completion: (map) {
          decryptedData = map;
          completer.complete();
        },
        isAsync: true);
    await completer.future;

    //then
    expect(decryptedData, data);
  });
}
