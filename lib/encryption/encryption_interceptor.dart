import "package:dio/dio.dart";
import "package:logger/logger.dart";

import "../assets/constants.dart";
import "payload_decrypter.dart";
import "payload_encrypter.dart";

class EncryptionInterceptor extends Interceptor {
  final String _rsaKey;
  final bool isEncryptionEnabled;
  static const int maxLogDataSize = 50;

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

  dynamic removeBase64DataForLogging(dynamic data) {
    if (data == null) {
      return data;
    }
    try {
      Map<dynamic, dynamic> mapData = Map<dynamic, dynamic>.from(data);
      return removeBase64(mapData: mapData, logData: {});
    } catch (_) {
      return data;
    }
  }

  Map<dynamic, dynamic> removeBase64(
      {required Map<dynamic, dynamic> mapData,
      required Map<dynamic, dynamic> logData}) {
    for (MapEntry entry in mapData.entries) {
      if (entry.value is String) {
        String value = entry.value;
        if (value.length > maxLogDataSize &&
            RegExp(r"^[a-zA-Z0-9+\r\n]+={0,2}$").hasMatch(value)) {
          logData[entry.key] =
              "Data size: ${value.length / (1024 * 1024)} mb";
        } else {
          logData[entry.key] = entry.value;
        }
      }
      // ^[a-zA-Z0-9+\r\n]+={0,2}$
      if (entry.value is Map) {
        Map<dynamic, dynamic> subData = {};
        logData[entry.key] = subData;
        removeBase64(mapData: entry.value, logData: subData);
      }
    }
    return logData;
  }
}
