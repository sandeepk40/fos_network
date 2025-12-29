import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";
import "package:storage/storage_manager.dart";
import "../assets/constants.dart";
import "../authorization/authorization_interceptor.dart";
import "../authorization/interceptor_without_auth.dart";
import "models/generate_otp_request_params.dart";
import "models/generate_otp_response.dart";
import "models/regenerate_otp_request_params.dart";
import "models/verify_otp_request_params.dart";
import "models/verify_otp_response.dart";

class LoginWithOtpApiCall {
  final Dio _dio;
  final Storage _localStorage;

  LoginWithOtpApiCall({required Dio dio, Storage? localStorage})
      : _dio = dio,
        _localStorage = localStorage ?? Storage.localManager;

  Future<GenerateOtpResponse> generateOtp(
      {required GenerateOtpRequestParams? params}) async {
    String? userId = await _localStorage.getItem(key: userID);
    final Response response = await _dio.post("/oauth/otp/v1/generateotp",
        data: params != null ? params.toJson() : null,
        options: Options(method: "POST", headers: {
          "Content-Type": "application/x-www-form-urlencoded",
          "userId": userId
        }));
    if (response.statusCode == 200) {
      return GenerateOtpResponse.fromJson(response.data);
    }
    return GenerateOtpResponse.fromJson(response.data);
  }

  Future<GenerateOtpResponse> reGenerateOtp(
      {required RegenerateOtpRequestParams? params}) async {
    String? userId = await Storage.localManager.getItem(key: userID);
    debugPrint(params?.toJson().toString());
    final Response response = await _dio.post("/oauth/otp/v1/regenerateotp",
        data: params != null ? params.toJson() : null,
        options: Options(method: "POST", headers: {
          "Content-Type": "application/x-www-form-urlencoded",
          "userId": userId,
          "Accept": "*/*"
        })
    );
    if (response.statusCode == 200) {
      return GenerateOtpResponse.fromJson(response.data);
    }
    return GenerateOtpResponse.fromJson(response.data);
  }

  Future<VerifyOtpResponse> verifyOtp(
      {required VerifyOtpRequestParams? params}) async {
    String? userId = await Storage.localManager.getItem(key: userID);
    final Response response = await _dio.post("/oauth/otp/v1/verifyotp",
        data: params != null ? params.toJson() : null,
        options: Options(method: "POST", headers: {
          "Content-Type": "application/x-www-form-urlencoded",
          "userId": userId,
          "Accept": "*/*"
        }
        ));
    if (response.statusCode == 200) {
      return VerifyOtpResponse.fromJson(response.data);
    }
    return VerifyOtpResponse.fromJson(response.data);
  }
}
