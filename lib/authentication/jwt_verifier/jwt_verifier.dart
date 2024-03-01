import "dart:convert";
import "dart:typed_data";

import "package:basic_utils/basic_utils.dart";
import "package:logger/logger.dart";

abstract class JWTVerifier {
  String base64Padded(String value);

  RSAPublicKey getPublicKeyFromBase64EncodedKey(String b64);

  String getHash(String name);

  bool verifyTokenSignature(
      {required String token, required String jwtPublicKey});

  bool verify(RSAPublicKey key, Uint8List body, Uint8List signature);
}

class JWTVerifierImpl implements JWTVerifier {
  late String token;
  late String jwtPublicKey;
  late RSAPublicKey rsaPublicKey;

  @override
  String base64Padded(String value) {
    final length = value.length;
    switch (length % 4) {
      case 2:
        return value.padRight(length + 2, "=");
      case 3:
        return value.padRight(length + 1, "=");
      default:
        return value;
    }
  }

  @override
  RSAPublicKey getPublicKeyFromBase64EncodedKey(String b64) {
    final pem = "-----BEGIN PUBLIC KEY-----\n$b64\n-----END PUBLIC KEY-----";
    return CryptoUtils.rsaPublicKeyFromPem(pem);
  }

  @override
  bool verifyTokenSignature(
      {required String token, required String jwtPublicKey}) {
    this.token = token;
    this.jwtPublicKey = jwtPublicKey;

    /// Initialise RSA PUBLIC Key
    try {
      rsaPublicKey = getPublicKeyFromBase64EncodedKey(jwtPublicKey);
    } catch (error) {
      Logger.log(
          level: FOSLogLevel.error,
          module: "JWT",
          message: "Exception in RSA Public Key: $error.");
    }

    /// Separate JWT token
    try {
      final parts = token.split(".");
      final body = utf8.encode("${parts[0]}.${parts[1]}");
      final signature = base64Url.decode(base64Padded(parts[2]));
      return verify(rsaPublicKey, Uint8List.fromList(body), signature);
    } catch (error) {
      Logger.log(
          level: FOSLogLevel.error,
          module: "JWT",
          message: "Exception while verifying signature: $error.");
      return false;
    }
  }

  @override
  bool verify(RSAPublicKey key, Uint8List body, Uint8List signature) {
    const String name = "RS256";
    try {
      final signer = Signer("${getHash(name)}/RSA");
      final params = PublicKeyParameter<RSAPublicKey>(key);

      signer.init(false, params);

      final msg = Uint8List.fromList(body);
      final sign = RSASignature(Uint8List.fromList(signature));

      return signer.verifySignature(msg, sign);
    } catch (error) {
      Logger.log(
          level: FOSLogLevel.error,
          module: "JWT",
          message: "Exception while verifying token signature: $error.");
      return false;
    }
  }

  @override
  String getHash(String name) {
    switch (name) {
      case "RS256":
        return "SHA-256";
      case "RS384":
        return "SHA-384";
      case "RS512":
        return "SHA-512";
      default:
        throw ArgumentError.value(name, "name", "unknown hash name");
    }
  }
}
