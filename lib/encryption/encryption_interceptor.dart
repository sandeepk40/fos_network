import "dart:convert";
import "dart:developer" as developer;

import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:fos_logger/logger.dart";

import "../assets/constants.dart";
import "payload_decrypter.dart";
import "payload_encrypter.dart";

class EncryptionInterceptor extends Interceptor {
  final String _rsaKey;
  final bool isEncryptionEnabled;
  final FirebaseAnalytics analytics;
  static const int maxLogDataSize = 500;

  EncryptionInterceptor(
      {required String rsaKey,
      this.isEncryptionEnabled = true,
      required this.analytics})
      : _rsaKey = rsaKey;

  bool cryptoEnabled() {
    return isEncryptionEnabled;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    var payload = options.data;

    dynamic logData = removeBase64DataForLogging(options.data);
    Logger.log(
        level: FOSLogLevel.info,
        module: "Encryption Interceptor",
        message: "===== Body (Un-Encrypted) =========");

    if (cryptoEnabled()) {
      PayloadEncrypter payloadEncrypter = PayloadEncrypter(rsaKey: _rsaKey);
      options.extra[AES_KEY] = payloadEncrypter.unencryptedAESKey;
      options.extra[unencryptedPayload] = logData;
      options.headers[X_ENCRYPTION_KEY] = payloadEncrypter.encryptedAESKey;

      if (options.data.runtimeType != Null) {
        payload = payloadEncrypter.encryptedPayload(payload: options.data);
      }
    }
    if (payload != null) {
      options.data = {"requestEncryptedData": payload};
    }

    try {
      developer.log("Request data: ${json.encode(logData)}");
    } catch (e) {
      developer.log(e.toString());
    }
    Logger.log(
        level: FOSLogLevel.debug,
        module: "Encryption Interceptor - Request",
        message:
            "\nCorrelation Id: ${options.extra[CORRELATION_ID]} \nUnencrypted Data: ${logData.toString()} \nEncryption Keys: ${options.headers.toString()} \nAES_KEY: $AES_KEY");

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    response.data = response.data["responseEncryptedData"];
    if (cryptoEnabled()) {
      var aesKey = response.requestOptions.extra[AES_KEY];
      PayloadDecrypter payloadDecrypter = PayloadDecrypter(aesKey: aesKey);
      try {
        bool isDocDownload =
            response.requestOptions.path.contains("/api/v1/documents") &&
                response.requestOptions.method == "GET";

        final decryptedData = payloadDecrypter.decryptPayload(
            payload: response.data,
            completion: (map) {
              final decryptedData = map;
              response.data = decryptedData;
              super.onResponse(response, handler);
            },
            isAsync: isDocDownload);
        response.data = decryptedData;
        try {
          developer.log("Response data--: ${json.encode(decryptedData)}");
        } catch (e) {
          developer.log(e.toString());
        }
        Logger.log(
            level: FOSLogLevel.info,
            module: "Encryption Interceptor - Response",
            message:
                "\nCorrelation Id: ${response.requestOptions.extra[CORRELATION_ID]} \nPayload decryption successful");
        if (isDocDownload == false) {
          super.onResponse(response, handler);
        }
      } catch (e, s) {
        Logger.log(
            level: FOSLogLevel.info,
            module: "Encryption Interceptor - Response in Error",
            message:
                "\nCorrelation Id: ${response.requestOptions.extra[CORRELATION_ID]} \nPayload decryption Failed \nError: ${e.toString()} \nENCRYPTED REQUEST BODY: ${response.requestOptions.data?["requestEncryptedData"]}\nPayload decryption Failed on data: ${response.data.toString()}\nUNENCRYPTED REQUEST BODY: ${response.requestOptions.extra[unencryptedPayload]} Url: ${response.realUri.toString()}\nHeaders: ${response.requestOptions.headers.toString()}\n");

        analytics
            .logEvent(name: "NETWORK_SUCCESS_DECRYPTION_FAILED", parameters: {
          "path": response.requestOptions.uri.toString(),
          "headers": response.requestOptions.headers.toString(),
          "http_status_code": response.statusCode ?? 0,
          "user_id": response.requestOptions.extra.isEmpty
              ? ""
              : response.requestOptions.extra["USER_ID"] ?? "",
          "error": e.toString(),
          "stacktrace": s.toString()
        });

        super.onResponse(response, handler);
      }
    }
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
        if (value.length > maxLogDataSize) {
          logData[entry.key] = "Data size ${value.length / (1024 * 1024)} mb";
        } else {
          logData[entry.key] = entry.value;
        }
      } else if (entry.value is Map) {
        Map<dynamic, dynamic> subData = {};
        logData[entry.key] = subData;
        removeBase64(mapData: entry.value, logData: subData);
      } else {
        logData[entry.key] = entry.value;
      }
      // ^[a-zA-Z0-9+\r\n]+={0,2}$
    }
    return logData;
  }
}
