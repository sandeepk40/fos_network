import "dart:typed_data";

import "package:basic_utils/basic_utils.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_logger/logger.dart";
import "package:network/authentication/jwt_verifier/jwt_verifier.dart";

void main() {
  late JWTVerifierImpl jwt;
  late String token;
  late String jwtPublicKey;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    Logger.setLoggerMock();

    /// Random JWT Token Containing payload: Foo Bar
    token =
        "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJmb28iOiJiYXIifQ.YHSMCF3EegI4GLg46jfD7HBEbqq7qgQ-wOlAnepxxe7Mewtrw3hvfM4bxAi70UqzNdCl3tIqvlATlTyG7VZf9tjb1PG9TGyEaqz87rJktsq0hUbZxKRZgbADHxKjUk_QVuwF39XYv4_ENYVUNDXU5nQJ_d1W2JW-1SzI3cwn_qRqyryyL_x6TOQbtbWdxusJBL-uJmE2XZMqGJah3ZrWICh_ehswwDfZXCifUfHYOnLlzoDuqzeYyoi1y_l83wIBaopF2lbopgjAdZGzrP2kUsDm2RlcGNAlGKGoV3W7rGuosGNsBDHkHYuIFwoPti77bcbticv2nBn1ksGmxvYxiw";

    /// Random Jwt RSA-256 Public Key for Foo Bar
    jwtPublicKey =
        "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAu1SU1LfVLPHCozMxH2Mo4lgOEePzNm0tRgeLezV6ffAt0gunVTLw7onLRnrq0/IzW7yWR7QkrmBL7jTKEn5u+qKhbwKfBstIs+bMY2Zkp18gnTxKLxoS2tFczGkPLPgizskuemMghRniWaoLcyehkd3qqGElvW/VDL5AaWTg0nLVkjRo9z+40RQzuVaE8AkAFmxZzow3x+VJYKdjykkJ0iT9wCS0DRTXu269V264Vf/3jvredZiKRkgwlL9xNAwxXFg0x/XFw005UWVRIkdgcKWTjpBP2dPwVZ4WWC+9aGVd+Gyn1o0CLelf4rEjGoXbAAEgAqeGUxrcIlbjXfbcmwIDAQAB";

    jwt = JWTVerifierImpl();
  });

  group("Test JWT Token", () {
    test("- Get RS256 hash", () {
      final String expectedHash = "SHA-256";
      final String actualHash = jwt.getHash("RS256");
      expect(actualHash, expectedHash);
    });

    test("- Get RS384 hash", () {
      final String expectedHash = "SHA-384";
      final String actualHash = jwt.getHash("RS384");
      expect(actualHash, expectedHash);
    });

    test("- Get RS512 hash", () {
      final String expectedHash = "SHA-512";
      final String actualHash = jwt.getHash("RS512");
      expect(actualHash, expectedHash);
    });
    test("- Unknown hash message", () {
      final String actualHash = jwt.getHash("RS123");
      expect(actualHash, "Unknown Hash Name: RS123");
    });

    test("- Get RSA Public Key From Base64 Encoded Key", () {
      final RSAPublicKey expectedRSAPublicKey =
          jwt.getPublicKeyFromBase64EncodedKey(jwtPublicKey);
      expect(expectedRSAPublicKey, isNotNull);
    });
    test("- Add Base64 Padding - when length %4 is 2", () {
      String originalSignature = token.split(".")[2];
      final String actualPaddedSignature = jwt.base64Padded(originalSignature);
      expect(actualPaddedSignature, "$originalSignature==");
    });
    test("- Add Base64 Padding - when length %4 is 3", () {
      String originalSignature =
          "YHSMCF3EegI4GLg46jfD7HBEbqq7qgQ-wOlAnepxxe7"; // length : 43
      final String actualPaddedSignature = jwt.base64Padded(originalSignature);
      expect(actualPaddedSignature, "$originalSignature=");
    });
    test("- Verify Token Signature - Success", () {
      final bool expected = true;
      final bool actual =
          jwt.verifyTokenSignature(token: token, jwtPublicKey: jwtPublicKey);
      expect(actual, expected);
    });
    test("- Verify Token Signature - Failure", () {
      final bool expected = false;
      jwt = JWTVerifierImpl();
      final bool actual = jwt.verifyTokenSignature(
        token: "SOME_RANDOM_TOKEN",
        jwtPublicKey: jwtPublicKey,
      );
      expect(actual, expected);
    });
    test("- Public RSA Key - Failure", () {
      final bool expected = false;
      jwt = JWTVerifierImpl();

      final bool actual = jwt.verifyTokenSignature(
        token: token,
        jwtPublicKey: "SOME_RANDOM_PUBLIC_KEY",
      );

      expect(actual, expected);
    });

    test("- Signature - Failure", () {
      final bool expected = false;
      BigInt modulus = BigInt.from(123);
      BigInt exponent = BigInt.from(456);
      jwt = JWTVerifierImpl();

      final bool actual = jwt.verify(
          RSAPublicKey(modulus, exponent), Uint8List(0), Uint8List(0));
      expect(actual, expected);
    });
  });
}
