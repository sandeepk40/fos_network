import "package:dio/dio.dart";
import "package:logger/logger.dart";

import "../assets/constants.dart";
import "payload_decrypter.dart";
import "payload_encrypter.dart";

class EncryptionInterceptor extends Interceptor {
  final String _rsaKey;
  final bool isEncryptionEnabled;

  EncryptionInterceptor(
      {required String rsaKey, this.isEncryptionEnabled = true})
      : _rsaKey = rsaKey {}

  bool cryptoEnabled() {
    return isEncryptionEnabled;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    var payload = options.data;
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "===== Body (Un-Encrypted) =========");
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "${options.data.toString()}");
    if (cryptoEnabled()) {
      PayloadEncrypter payloadEncrypter = PayloadEncrypter(rsaKey: _rsaKey);
      options.extra[AES_KEY] = payloadEncrypter.unencryptedAESKey;
      options.headers[X_ENCRYPTION_KEY] = payloadEncrypter.encryptedAESKey;

      if (options.data.runtimeType != Null) {
        payload = payloadEncrypter.encryptedPayload(payload: options.data);
      }
    }
    if (payload != null) {
      options.data = {"requestEncryptedData": payload};
    }

    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "===== Body (Encrypted) =========");
    Logger.log(
        level: FOSLogLevel.debug,
        module: "NETWORK",
        message: "Encryption keys: ${options.headers.toString()}");
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "Data:${options.data.toString()}");
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    response.data = response.data["responseEncryptedData"];
    if (cryptoEnabled()) {
      var aesKey = response.requestOptions.extra[AES_KEY];
      PayloadDecrypter payloadDecrypter = PayloadDecrypter(aesKey: aesKey);
      try {
        final decryptedData =
            payloadDecrypter.decryptPayload(payload: response.data);
        response.data = decryptedData;
        Logger.log(
            level: FOSLogLevel.info,
            module: "NETWORK",
            message: "Payload decryption successful");
      } catch (e) {
        Logger.log(
            level: FOSLogLevel.error,
            module: "NETWORK",
            message:
                "Payload decryption Failed on data: ${response.data.toString()}");
      }
    }
    super.onResponse(response, handler);
  }
}
