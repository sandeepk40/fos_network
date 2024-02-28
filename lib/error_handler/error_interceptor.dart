import "dart:typed_data";

import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:fnc/notification_center.dart";
import "package:logger/logger.dart";

import "../assets/constants.dart";
import "../authentication/apigee/apigee_auth.dart";
import "../encryption/payload_decrypter.dart";
import "interceptor_error_response.dart";

class ErrorInterceptor extends Interceptor {
  final FirebaseAnalytics analytics;
  final ApigeeAuth _apigeeAuth;

  static int? getStatusCode;

  ErrorInterceptor({required this.analytics}) : _apigeeAuth = ApigeeAuthImpl();

  ErrorInterceptor.fromTest(
      {required ApigeeAuth apigeeAuth, required this.analytics})
      : _apigeeAuth = apigeeAuth;

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    var errorResponse = {};
    var aesKey = err.requestOptions.extra[AES_KEY];

    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message: "============== API CALL ERROR ==============");
    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message: "Access token: ${await _apigeeAuth.accessToken}");
    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message:
            "Access token expiry time: ${await _apigeeAuth.accessTokenExpiry}");

    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message:
            "${err.requestOptions.uri.toString()},Error Type: ${err.type.toString()} Status Code: ${err.response?.statusCode}");
    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Intercept",
        message:
            "${err.requestOptions.uri.toString()}, Response Code: ${err.response?.data.toString()}");

    if (err.response?.statusCode == 401) {
      Logger.log(
          level: FOSLogLevel.info,
          module: "Error Intercept",
          message: "Access Token is invalid");
      await _apigeeAuth.clearTokens();
      NotificationCenter().notify(NotificationCentreKey.tokenExpiry.name);
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
      return;
    }

    if (aesKey != null) {
      try {
        errorResponse = PayloadDecrypter(aesKey: aesKey).decryptPayload(
                payload: err.response?.data?["responseEncryptedData"] ?? "") ??
            {};
        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "Decrypted error response successful, Response data: ${errorResponse.toString()}");
      } catch (e) {
        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "========= Payload Decryption Failure Started, AES: ${aesKey.toString()} =========");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message: "Catch error: ${e.toString()}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message: "Url: ${err.requestOptions.uri.toString()}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "ENCRYPTED RESPONSE BODY: ${err.response?.data?["responseEncryptedData"]}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "ENCRYPTED REQUEST BODY: ${err.requestOptions.data?["requestEncryptedData"]}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "UNENCRYPTED REQUEST BODY: ${err.requestOptions.extra[unencryptedPayload]}");

        Logger.log(
            level: FOSLogLevel.error,
            module: "Decryption",
            message:
                "========= Payload Decryption Failure Ended, AES: ${aesKey.toString()} =========");

        analytics
            .logEvent(name: "NETWORK_ERROR_DECRYPTION_FAILED", parameters: {
          "path": err.requestOptions.uri.toString(),
          "http_status_code": "${err.response?.statusCode}",
          "headers": err.requestOptions.headers.toString(),
          "error": e.toString(),
          "data": "${err.response?.data.toString()}",
          "user_id": err.requestOptions.extra["USER_ID"],
        });
      }
    }
    if (err.type == DioExceptionType.receiveTimeout) {
      getStatusCode = 408;
    } else {
      getStatusCode = err.response?.statusCode;
    }
    var response = err.response;

    if (errorResponse.isNotEmpty) {
      response?.data = errorResponse;
    }
    analytics.logEvent(name: "NETWORK_API_FAILED", parameters: {
      "path": err.requestOptions.uri.toString(),
      "http_status_code": "${err.response?.statusCode}",
      "headers": err.requestOptions.headers.toString(),
      "error_type": err.type.toString(),
      "user_id": err.requestOptions.extra["USER_ID"],
      "data": "${err.response?.data.toString()}"
    });
    if (response == null || response.data is Uint8List) {
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
    } else if ((response.data as Map).isEmpty) {
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
    } else {
      handler.resolve(response);
    }
  }
}
