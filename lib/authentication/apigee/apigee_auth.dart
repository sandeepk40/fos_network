import "dart:convert";

import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:jwt_decoder/jwt_decoder.dart";
import "package:logger/logger.dart";
import "package:storage/storage.dart";

import "../../assets/constants.dart";
import "../../endpoints/login/models/generate_access_token_resp.dart";
import "apigee_auth_model.dart";
import "apigee_auth_storage.dart";

abstract class ApigeeAuth {
  Future<bool> get isLoggedIn;

  Future<String?> get accessToken;

  Future<bool> generateAccessToken(
      {required String authCode, required String sapId});
}

class ApigeeAuthImpl implements ApigeeAuth {
  final String _clientId;
  final String _clientSecret;
  final String _hostName;
  final String _authExpiryBuffer;
  final ApigeeAuthStorage _apigeeAuthStorage;
  final Storage _sharedPreference;
  late Dio _dio;

  ApigeeAuthImpl()
      : _apigeeAuthStorage = ApigeeAuthStorageImpl(Storage.secureManager),
        _clientId = Config.manager.get(ConfigKeys.clientId),
        _clientSecret = Config.manager.get(ConfigKeys.clientSecret),
        _authExpiryBuffer =
            Config.manager.get(ConfigKeys.authTokenExpiryBuffer),
        _hostName = Config.manager.get(ConfigKeys.apigeeHostName),
        _sharedPreference = Storage.localManager {
    final baseOptions = BaseOptions(baseUrl: _hostName);
    _dio = Dio(baseOptions);
  }

  @override
  Future<bool> generateAccessToken(
      {required String authCode, required String sapId}) async {
    final headers = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Basic $_authKey"
    };

    final data = {
      "grant_type": "authorization_code",
      "code": authCode,
      "redirect_uri": "mffos://login-callback"
    };

    _dio.options.headers = headers;
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "============== API CALL REQUEST ==============");
    Logger.log(
        level: FOSLogLevel.debug,
        module: "AUTH",
        message: "URL: ${_dio.options.headers.toString()}");
    Logger.log(
        level: FOSLogLevel.debug,
        module: "AUTH",
        message:
            "URL: ${_url(TokenMethod.generate).toString()}, Headers: ${_dio.options.headers.toString()}, Post Data: ${data.toString()}");
    try {
      final response = await _dio.post(_url(TokenMethod.generate), data: data);
      final apiResponse =
          GenerateAccessTokenResp.fromJson(json.decode(response.data));

      final result = _validateSAPId(apiResponse, sapId);
      if (result) {
        await _apigeeAuthStorage.saveTokens(
            apigeeAuthModel:
                ApigeeAuthModel.fromAPIResponse(apiResponse: apiResponse));

        /// Storing the SapId in local storage
        await _sharedPreference.setItem(key: userID, value: sapId);
      }
      Logger.log(
          level: FOSLogLevel.info,
          module: "NETWORK",
          message: "============== API CALL RESPONSE ==============");
      Logger.log(
          level: FOSLogLevel.info,
          module: "NETWORK",
          message: "Response Status code: ${response.statusCode}");
      return result;
    } on Exception catch (e) {
      Logger.log(
          level: FOSLogLevel.error,
          module: "AUTH",
          message: "Exception while generating SAP Code: ${e.toString()}");
    }

    return false;
  }

  @override
  Future<bool> get isLoggedIn async {
    ApigeeAuthModel apigeeAuthModel = await _apigeeAuthStorage.getTokens();
    int expiryBuffer = int.parse(_authExpiryBuffer);
    if (apigeeAuthModel.isAccessTokenValid(expiryBuffer: expiryBuffer)) {
      return true;
    }
    if (apigeeAuthModel.isRefreshTokenValid) {
      final apiResponse = await _generateAccessTokenFromRefreshToken(
          apigeeAuthModel: apigeeAuthModel);
      if (apiResponse != null) {
        await _apigeeAuthStorage.saveTokens(
            apigeeAuthModel:
                ApigeeAuthModel.fromAPIResponse(apiResponse: apiResponse));
        return true;
      }
    }

    await _apigeeAuthStorage.clearTokens();
    return false;
  }

  @override
  Future<String?> get accessToken async {
    ApigeeAuthModel apigeeAuthModel = await _apigeeAuthStorage.getTokens();
    int expiryBuffer = int.parse(_authExpiryBuffer);
    if (apigeeAuthModel.isAccessTokenValid(expiryBuffer: expiryBuffer)) {
      return apigeeAuthModel.accessToken;
    }
    if (apigeeAuthModel.isRefreshTokenValid) {
      final apiResponse = await _generateAccessTokenFromRefreshToken(
          apigeeAuthModel: apigeeAuthModel);
      if (apiResponse != null) {
        final apigeeAuthModel =
            ApigeeAuthModel.fromAPIResponse(apiResponse: apiResponse);
        await _apigeeAuthStorage.saveTokens(apigeeAuthModel: apigeeAuthModel);
        return apigeeAuthModel.accessToken;
      }
    }

    await _apigeeAuthStorage.clearTokens();
    return null;
  }

  Future<GenerateAccessTokenResp?> _generateAccessTokenFromRefreshToken(
      {required ApigeeAuthModel apigeeAuthModel}) async {
    final headers = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Authorization": "Basic $_authKey"
    };

    final data = {
      "grant_type": "refresh_token",
      "refresh_token": apigeeAuthModel.refreshToken
    };

    _dio.options.headers = headers;

    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "============== API CALL REQUEST ==============");
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: _dio.options.baseUrl + _url(TokenMethod.regenerate));
    Logger.log(
        level: FOSLogLevel.debug,
        module: "NETWORK",
        message: "Headers: ${_dio.options.headers.toString()}");
    Logger.log(
        level: FOSLogLevel.debug,
        module: "NETWORK",
        message: "Post Data: ${data.toString()}");
    try {
      final response =
          await _dio.post(_url(TokenMethod.regenerate), data: data);
      final apiResponse =
          GenerateAccessTokenResp.fromJson(json.decode(response.data));
      return apiResponse;
    } on Exception catch (e) {
      Logger.log(
          level: FOSLogLevel.error,
          module: "AUTH",
          message:
              "Exception is in getting AccessToken using refresh Token ->: ${e.toString()}");
    }
    return null;
  }

  bool _validateSAPId(
      GenerateAccessTokenResp apiResponse, String uiGeneratedSAPId) {
    Map<String, dynamic>? decodedToken =
        JwtDecoder.tryDecode(apiResponse.idToken);
    final serverReturnedSAPId = decodedToken?["sub"];
    return serverReturnedSAPId == uiGeneratedSAPId;
  }

  String get _authKey {
    final String credentials = "$_clientId:$_clientSecret";
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    return stringToBase64.encode(credentials);
  }

  String _url(TokenMethod tokenMethod) {
    switch (tokenMethod) {
      case TokenMethod.generate:
        return TOKEN_PATH + generateUrl;
      case TokenMethod.revoke:
        return TOKEN_PATH + revokeUrl;
      case TokenMethod.validate:
        return TOKEN_PATH + validateUrl;
      case TokenMethod.regenerate:
        return TOKEN_PATH + regenerateUrl;
    }
  }

  @visibleForTesting
  bool validateSAPId(
      GenerateAccessTokenResp apiResponse, String uiGeneratedSAPId) {
    return _validateSAPId(apiResponse, uiGeneratedSAPId);
  }

  @visibleForTesting
  String url(TokenMethod tokenMethod) {
    return _url(tokenMethod);
  }

  @visibleForTesting
  Future<GenerateAccessTokenResp?> generateAccessTokenFromRefreshToken(
      {required ApigeeAuthModel apigeeAuthModel}) async {
    return _generateAccessTokenFromRefreshToken(
        apigeeAuthModel: apigeeAuthModel);
  }

  @visibleForTesting
  ApigeeAuthImpl.fromTest(
      this._apigeeAuthStorage,
      this._clientId,
      this._clientSecret,
      this._hostName,
      this._sharedPreference,
      this._dio,
      this._authExpiryBuffer) {
    ApigeeAuthImpl();
  }
}
