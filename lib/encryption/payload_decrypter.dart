import "dart:convert";
import "dart:isolate";
import "dart:typed_data";

import "package:convert/convert.dart";
import "package:crypto/crypto.dart" as crypto;
import "package:encrypt/encrypt.dart";
import "package:flutter/cupertino.dart" as cupertino;
import "package:logger/logger.dart";

class PayloadDecrypter {
  late String _aesKey;

  PayloadDecrypter({required String aesKey}) {
    _aesKey = aesKey;
  }

  Map<dynamic, dynamic>? decryptPayload(
      {required String payload,
      Function(Map<dynamic, dynamic>)? completion,
      bool isAsync = false}) {
    Logger.log(
        level: FOSLogLevel.info,
        module: "Payload Decryption",
        message: "####### Payload Decryption Started ##########");

    final crypto.Digest aesDigest = crypto.sha256.convert(utf8.encode(_aesKey));
    final res = aesDigest.toString();
    Logger.log(
        level: FOSLogLevel.info,
        module: "Payload Decryption",
        message: "RES: $res");

    String newAesKey = "";
    for (int i = 0; i < 32; i++) {
      newAesKey = newAesKey + res[i];
    }
    Logger.log(
        level: FOSLogLevel.info,
        module: "Payload Decryption",
        message: "New key: $newAesKey");
    final decrypter = Encrypter(
      AES(Key.fromUtf8(newAesKey), mode: AESMode.cbc),
    );
    final nonce = payload.split(".")[0];
    final encryptedData = payload.split(".")[1];
    final nonceBytes = hex.decode(nonce);
    final iv = IV(nonceBytes as Uint8List);
    Encrypted encrypted = Encrypted.fromBase64(encryptedData);
    Logger.log(
        level: FOSLogLevel.info,
        module: "Payload Decryption",
        message: "isAsync: $isAsync");
    if (isAsync) {
      _decryptUsingIsolate(encrypted, iv, decrypter, (decrypted) {
        if (decrypted == "::ERROR::") {
          cupertino.debugPrint("payload decrypt error from library");
          completion?.call({});
        } else {
          completion?.call(json.decode(decrypted));
        }
      });
      Logger.log(
          level: FOSLogLevel.info,
          module: "Payload Decryption",
          message: "returning null");
      return null;
    } else {
      final decrypted = decrypter.decrypt(encrypted, iv: iv);

      Logger.log(
          level: FOSLogLevel.info,
          module: "Payload Decryption",
          message: "got decrypted json");
      return json.decode(decrypted);
    }
  }

  // Reason for isolate: https://github.com/leocavalcante/encrypt/issues/64
  // `decrypter.decrypt(encrypted, iv: iv)` block main thread -> Issue is evident when downloading document.
  Future<void> _decryptUsingIsolate(Encrypted encrypted, IV iv,
      Encrypter decrypter, Function(String) completion) async {
    final receivePort = ReceivePort();

    final isolate = await Isolate.spawn(
      _decrypt,
      [encrypted, iv, decrypter, receivePort.sendPort],
    );

    receivePort.listen((message) {
      receivePort.close();
      isolate.kill();
      completion(message);
    });
  }

  void _decrypt(List<Object> arguments) {
    Encrypted encrypted = arguments[0] as Encrypted;
    IV iv = arguments[1] as IV;
    Encrypter decrypter = arguments[2] as Encrypter;
    SendPort sendPort = arguments[3] as SendPort;

    try {
      final decrypted = decrypter.decrypt(encrypted, iv: iv);
      sendPort.send(decrypted);
    } catch (e) {
      sendPort.send("::ERROR::");
    }
  }
}
