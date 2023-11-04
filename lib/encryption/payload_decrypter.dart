import "dart:convert";
import "dart:typed_data";

import "package:convert/convert.dart";
import "package:encrypt/encrypt.dart";
import "package:crypto/crypto.dart" as crypto;

class PayloadDecrypter {
  late String _aesKey;

  PayloadDecrypter({required String aesKey}) {
    _aesKey = aesKey;
  }

  Map<dynamic, dynamic> decryptPayload({required String payload}) {
    final crypto.Digest aesDigest = crypto.sha256.convert(utf8.encode(_aesKey));
    final res = aesDigest.toString();
    String newAesKey = "";
    for (int i = 0; i < 32; i++) {
      newAesKey = newAesKey + res[i];
    }
    final decrypter = Encrypter(
      AES(Key.fromUtf8(newAesKey), mode: AESMode.cbc),
    );
    final nonce = payload.split(".")[0];
    final encryptedData = payload.split(".")[1];
    final nonceBytes = hex.decode(nonce);
    final iv = IV(nonceBytes as Uint8List);
    Encrypted encrypted = Encrypted.fromBase64(encryptedData);
    final decrypted = decrypter.decrypt(encrypted, iv: iv);
    return json.decode(decrypted);
  }
}
