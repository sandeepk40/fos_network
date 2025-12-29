import "dart:convert";

import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:jwt_decoder/jwt_decoder.dart";
import "package:fos_logger/logger.dart";
import "package:storage/storage.dart";

import "../../assets/constants.dart";
import "../../endpoints/login/models/apigee_access_token_resp.dart";
import "../../endpoints/login/models/generate_access_token_resp.dart";
import "../../networkmanager/dio_network_manager.dart";
import "../../utils/code_challenge_provider.dart";
import "../jwt_verifier/jwt_verifier.dart";
import "../model/jwt_failure_model.dart";
import "../model/user_info_model.dart";
import "apigee_auth_model.dart";
import "apigee_auth_storage.dart";

abstract class ApigeeAuth {
  Future<bool> get isLoggedIn;

  Future<String?> get accessToken;

  Future<String> get refreshToken;

  Future<String?> get accessTokenExpiry;

  Future<void> clearTokens();

  Future<void> revokeAccessToken({required String accessToken});

  Future<void> revokeRefreshToken({required String refreshToken});

  Future<UserInfoModel?> generateAccessToken(
      {required String? authCode,
      required String? sapId,
      bool isOtpValidation = false});

  Future<ApigeeAccessTokenResp?> generateAccessTokenFromApigeeDev({
    required String sapId,
  });
}

class ApigeeAuthImpl implements ApigeeAuth {
  final String _clientId;
  final String _hostName;
  final int _authExpiryBuffer;
  final ApigeeAuthStorage _apigeeAuthStorage;
  final Storage _sharedPreference;
  final Storage _securedStorage;
  late Dio _dio;
  late UserInfoModel userInfoModel;
  late String jwtPublicKey;
  late JWTVerifier jwtVerifier;

  ApigeeAuthImpl()
      : _apigeeAuthStorage = ApigeeAuthStorageImpl(Storage.secureManager),
        _clientId = Config.manager.getStringConfig(key: ConfigKeys.clientId),
        jwtVerifier = JWTVerifierImpl(),
        _authExpiryBuffer =
            Config.manager.getIntConfig(key: ConfigKeys.authTokenExpiryBuffer),
        _hostName =
            Config.manager.getStringConfig(key: ConfigKeys.apigeeHostName),
        _securedStorage = Storage.secureManager,
        _sharedPreference = Storage.localManager {
    final baseOptions = BaseOptions(baseUrl: _hostName);

    jwtPublicKey = Config.manager.getStringConfig(key: ConfigKeys.jwtPublicKey);

    _dio = Dio(baseOptions);
  }

  @override
  Future<bool> get isLoggedIn async {
    ApigeeAuthModel apigeeAuthModel = await _apigeeAuthStorage.getTokens();
    if (apigeeAuthModel.isAccessTokenValid(expiryBuffer: _authExpiryBuffer)) {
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
  Future<void> clearTokens() async {
    await _apigeeAuthStorage.clearTokens();
    Logger.log(
        level: FOSLogLevel.info,
        module: "APIGEE AUTH",
        message: "Token Cleared");
  }

  @override
  Future<String?> get accessToken async {
    ApigeeAuthModel apigeeAuthModel = await _apigeeAuthStorage.getTokens();

    if (apigeeAuthModel.isAccessTokenValid(expiryBuffer: _authExpiryBuffer)) {
      return apigeeAuthModel.accessToken;
    }

    if (apigeeAuthModel.isRefreshTokenValid &&
        !REFRESH_TOKEN_CALL_IN_PROGRESS) {
      REFRESH_TOKEN_CALL_IN_PROGRESS = true;

      final apiResponse = await _generateAccessTokenFromRefreshToken(
          apigeeAuthModel: apigeeAuthModel);
      if (apiResponse != null) {
        final apigeeAuthModel =
            ApigeeAuthModel.fromAPIResponse(apiResponse: apiResponse);
        await _apigeeAuthStorage.saveTokens(apigeeAuthModel: apigeeAuthModel);
        REFRESH_TOKEN_CALL_IN_PROGRESS = false;
        return apigeeAuthModel.accessToken;
      } else {
        Logger.log(
            level: FOSLogLevel.info,
            module: "NETWORK",
            message: "Failed regenerating access token from refresh token");
      }
      REFRESH_TOKEN_CALL_IN_PROGRESS = false;
    }

    await _apigeeAuthStorage.clearTokens();
    return null;
  }

  @override
  Future<String> get refreshToken async {
    ApigeeAuthModel apigeeAuthModel = await _apigeeAuthStorage.getTokens();
    return apigeeAuthModel.refreshToken;
  }

  @override
  Future<String?> get accessTokenExpiry async {
    ApigeeAuthModel apigeeAuthModel = await _apigeeAuthStorage.getTokens();
    var result = apigeeAuthModel.accessTokenExpiry;
    return result.toString();
  }

  Future<GenerateAccessTokenResp?> _generateAccessTokenFromRefreshToken(
      {required ApigeeAuthModel apigeeAuthModel}) async {
    CodeChallengeProvider codeChallengeProvider =
        await CodeChallengeProvider.getInstance(_securedStorage);

    final headers = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Referrer-Policy": "no-referrer"
    };
    final data = {
      "grant_type": "refresh_token",
      "refresh_token": apigeeAuthModel.refreshToken,
      "client_id": _clientId,
      "code_verifier": await codeChallengeProvider.randomGeneratedString,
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

      bool isJWTVerified = jwtVerifier.verifyTokenSignature(
          token: apiResponse.idToken, jwtPublicKey: jwtPublicKey);
      if (!isJWTVerified) {
        Logger.log(
            level: FOSLogLevel.error,
            module: "AUTH",
            message: "Failed to verify jwt signature");
        return null;
      }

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

  UserInfoModel? _validateSAPId(
      GenerateAccessTokenResp apiResponse, String uiGeneratedSAPId) {
    final Map<String, dynamic>? decodedToken = decodeTokenUsingId(apiResponse);
    if (decodedToken != null && decodedToken.isNotEmpty) {
      final serverReturnedSAPId = decodedToken["sub"];
      if (serverReturnedSAPId == uiGeneratedSAPId) {
        final model = UserInfoModel.fromJson(decodedToken);
        return model;
      }
    }
    return null;
  }

  Map<String, dynamic>? decodeTokenUsingId(
      GenerateAccessTokenResp apiResponse) {
    return JwtDecoder.tryDecode(apiResponse.idToken);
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

  String _buildUrl(String sapId) {
    return apigeeDevHostPath + sapId;
  }

  @visibleForTesting
  UserInfoModel? validateSAPId(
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
      this._hostName,
      this._sharedPreference,
      this._dio,
      this._authExpiryBuffer,
      this.jwtPublicKey,
      this.jwtVerifier,
      this._securedStorage) {
    ApigeeAuthImpl();
  }

  @override
  Future<UserInfoModel?> generateAccessToken(
      {required String? authCode,
      required String? sapId,
      bool isOtpValidation = false}) async {
    CodeChallengeProvider codeChallengeProvider =
        await CodeChallengeProvider.getInstance(_securedStorage);
    final headers = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
      "Referrer-Policy": "no-referrer"
    };

    final data = {
      "grant_type": "authorization_code",
      "code": authCode,
      "redirect_uri": "mffos://login-callback",
      "code_verifier": await codeChallengeProvider.randomGeneratedString,
      "client_id": _clientId,
      "isOtpValidation": isOtpValidation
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

      bool isJWTVerified = jwtVerifier.verifyTokenSignature(
          token: apiResponse.idToken, jwtPublicKey: jwtPublicKey);
      if (!isJWTVerified && !isOtpValidation) {
        Logger.log(
            level: FOSLogLevel.error,
            module: "AUTH",
            message: "Failed to verify jwt signature");
        return JWTFailureModel();
      }

      final UserInfoModel? result = _validateSAPId(apiResponse, sapId ?? "");
      if (result != null || isOtpValidation) {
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

    return null;
  }

  Future<void> _revokeToken(String token) async {
    final headers = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
    };

    final data = {"token": token};

    _dio.options.headers = headers;
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "============== API CALL REQUEST ==============");
    Logger.log(
        level: FOSLogLevel.debug,
        module: "AUTH",
        message:
            "URL: ${_dio.options.baseUrl + _url(TokenMethod.revoke).toString()}");
    Logger.log(
        level: FOSLogLevel.debug,
        module: "AUTH",
        message:
            "Headers: ${_dio.options.headers.toString()}, Post Data: ${data.toString()}");

    try {
      await _dio.post(_url(TokenMethod.revoke), data: data);
    } on Exception catch (e) {
      Logger.log(
          level: FOSLogLevel.error,
          module: "AUTH",
          message: "Exception is in revoking Token ->: ${e.toString()}");
    }
  }

  @override
  Future<void> revokeAccessToken({required String accessToken}) async {
    await _revokeToken(accessToken);
    Logger.log(
        level: FOSLogLevel.info,
        module: "AUTH",
        message: "Access token successfully revoked");
  }

  @override
  Future<void> revokeRefreshToken({required String refreshToken}) async {
    await _revokeToken(refreshToken);
    Logger.log(
        level: FOSLogLevel.info,
        module: "AUTH",
        message: "Refresh token successfully revoked");
  }

  @override
  Future<ApigeeAccessTokenResp?> generateAccessTokenFromApigeeDev(
      {required String sapId}) async {
    final baseOptions = BaseOptions(baseUrl: "https://api-dev.mmfsl.com/");
    Dio dio = Dio(baseOptions);
    final headers = {
      "Accept": "application/json",
      "Content-Type": "application/x-www-form-urlencoded",
    };

    final data = {"grant_type": "client_credentials"};
    dio.options.headers = headers;

    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "============== API CALL REQUEST ==============");
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "${dio.options.baseUrl}${_buildUrl(sapId)}");
    Logger.log(
        level: FOSLogLevel.debug,
        module: "NETWORK",
        message: "Headers: ${dio.options.headers.toString()}");
    try {
      final response = await dio.post(_buildUrl(sapId), data: data);
      final apiResponse = ApigeeAccessTokenResp.fromJson(response.data);
      final apigeeAuthModel =
          ApigeeAuthModel.fromApigeeAPIResponse(apiResponse: apiResponse);
      await _apigeeAuthStorage.saveTokens(apigeeAuthModel: apigeeAuthModel);
      await _sharedPreference.setItem(key: userID, value: sapId);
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
}
