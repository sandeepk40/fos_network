import "package:dio/dio.dart";
import "package:logger/logger.dart";

import "../assets/constants.dart";
import "../encryption/payload_decrypter.dart";
import "interceptor_error_response.dart";

class ErrorInterceptor extends Interceptor {
  static int? getStatusCode;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    var errorResponse = {};
    Logger.log(
        level: FOSLogLevel.error,
        module: "NETWORK",
        message: "============== API CALL ERROR ==============");
    Logger.log(
        level: FOSLogLevel.error,
        module: "NETWORK",
        message:
            "${err.requestOptions.uri.toString()}, Status Code: ${err.response?.statusCode}");
    Logger.log(
        level: FOSLogLevel.error,
        module: "NETWORK",
        message:
            "${err.requestOptions.uri.toString()}, Response Code: ${err.response?.data.toString()}");
    if (err.requestOptions.extra[AES_KEY] != null) {
      try {
        errorResponse =
            PayloadDecrypter(aesKey: err.requestOptions.extra[AES_KEY])
                .decryptPayload(
                    payload: err.response?.data?["responseEncryptedData"]);
        Logger.log(
            level: FOSLogLevel.error,
            module: "NETWORK",
            message: "Decrypted error response successful");
      } catch (e) {
        Logger.log(
            level: FOSLogLevel.error,
            module: "NETWORK",
            message: "Decrypted error response failed");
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
    if (response == null || (response.data as Map).isEmpty) {
      handler.resolve(Response(
        requestOptions: RequestOptions(),
        data: ErrorInterceptorConstants.kInterceptorError,
      ));
    } else {
      handler.resolve(response);
    }
  }
}
