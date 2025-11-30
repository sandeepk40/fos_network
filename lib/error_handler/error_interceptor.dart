import "dart:typed_data";

import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:fnc/notification_center.dart";
import "package:fos_logger/logger.dart";

import "../assets/constants.dart";
import "../authentication/apigee/apigee_auth.dart";
import "../encryption/payload_decrypter.dart";
import "../networkmanager/request_queue_interceptor.dart";
import "../utils/helper.dart";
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
    // super.onError(err, handler);
    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Interceptor",
        message: "============== API CALL ERROR ==============");
    Logger.log(
        level: FOSLogLevel.error,
        module: "Error Interceptor",
        message:
            "\nCorrelation Id: ${err.requestOptions.extra[CORRELATION_ID]} \nError Type: ${err.type.toString()}\nStatus Code: ${err.response?.statusCode} \nAccess token: ${await _apigeeAuth.accessToken}\nAccess token expiry time: ${await _apigeeAuth.accessTokenExpiry}\nRequest Options: ${err.requestOptions.uri.toString()}\nRequest ${err.requestOptions.uri.toString()} \nResponse Code: ${err.response?.data.toString()}\n");

    if (err.response?.statusCode == 401) {
      Logger.log(
          level: FOSLogLevel.info,
          module: "Error Interceptor",
          message: "Access Token is invalid");
      await _apigeeAuth.clearTokens();
      NotificationCenter().notify(NotificationCentreKey.tokenExpiry.name);
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
      return;
    } else if (err.response?.statusCode != null &&
        err.response!.statusCode! > 500) {
      var response = ErrorInterceptorConstants.kApigeeError;
      response["errorResponse"]["code"] = err.response?.statusCode.toString();
      var apigeeMessage =
          response["errorResponse"]["messages"].first.split("\n");
      response["errorResponse"]["messages"].clear();
      response["errorResponse"]["messages"] = [
        "${Helper.getServiceName(err)}\n${apigeeMessage.last}"
      ];
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: response,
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
            module: "Error Interceptor - Decryption",
            message:
                "\nDecrypted error response successful\nCorrelation Id: ${err.requestOptions.extra[CORRELATION_ID]}\nResponse data: ${errorResponse.toString()}\n");
      } catch (e) {
        Logger.log(
            level: FOSLogLevel.error,
            module: "Error Interceptor - Decryption Failure Started",
            message:
                "\nCorrelation Id: ${err.requestOptions.extra[CORRELATION_ID]}\nAES: ${aesKey.toString()}\nCatch error: ${e.toString()}\nUrl: ${err.requestOptions.uri.toString()}\nENCRYPTED RESPONSE BODY: ${(err.response?.data is Map) ? (err.response?.data?["responseEncryptedData"]) : err.response?.data}\nENCRYPTED REQUEST BODY: ${err.requestOptions.data?["requestEncryptedData"]}\nUNENCRYPTED REQUEST BODY: ${err.requestOptions.extra[unencryptedPayload]}");

        analytics
            .logEvent(name: "NETWORK_ERROR_DECRYPTION_FAILED", parameters: {
          "path": err.requestOptions.uri.toString(),
          "http_status_code": "${err.response?.statusCode}",
          "headers": err.requestOptions.headers.toString(),
          "error": e.toString(),
          "data": "${err.response?.data.toString()}",
          "user_id": err.requestOptions.extra.isEmpty
              ? ""
              : err.requestOptions.extra["USER_ID"] ?? "",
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
      "paath": err.requestOptions.uri.toString(),
      "http_status_code": "${err.response?.statusCode}",
      "headers": err.requestOptions.headers.toString(),
      "error_type": err.type.toString(),
      "user_id": err.requestOptions.extra.isEmpty
          ? ""
          : err.requestOptions.extra["USER_ID"] ?? "",
      "data": "${err.response?.data.toString()}"
    });
    if (response == null || response.data is Uint8List) {
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
    } else if (response.data is Map && (response.data as Map).isEmpty) {
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
    } else if (response.data is Map || response.data is String) {
      var data = {
        "status": "error",
        "errorResponse": {
          "code": "0000",
          "messages": [response.data]
        }
      };

      handler.resolve(
        Response(
          requestOptions: RequestOptions(),
          data: response.data is String ? data : response.data,
        ),
      );
      //handler.resolve(response);
    } else {
      handler.resolve(response);
    }
  }
}
