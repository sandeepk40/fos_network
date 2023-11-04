import "package:flutter_test/flutter_test.dart";
import "package:logger/logger.dart";
import "package:network/encryption/payload_decrypter.dart";
import "package:network/encryption/payload_encrypter.dart";

import "rsa_keys.dart";

void main() {
  late PayloadEncrypter payloadEncrypter;
  late PayloadDecrypter payloadDecrypter;
  setUpAll(() {
    Logger.setLoggerMock();
    payloadEncrypter = PayloadEncrypter(rsaKey: PUBLIC_KEY_STRING);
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
}
