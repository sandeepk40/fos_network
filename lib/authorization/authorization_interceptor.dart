import "dart:io";

import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:flutter/cupertino.dart";
import "package:fos_logger/logger.dart";
import "package:package_info_plus/package_info_plus.dart";
import "package:storage/storage_manager.dart";
import "package:uuid/uuid.dart";

import "../assets/constants.dart";
import "../authentication/apigee/apigee_auth.dart";
import "../networkmanager/dio_network_manager.dart";
import "../utils/helper.dart";

class AuthorizationInterceptor extends Interceptor {
  final FirebaseAnalytics analytics;
  final ApigeeAuth _apigeeAuth;
  final Storage _storage;
  final Uuid uuid;

  AuthorizationInterceptor()
      : _apigeeAuth = ApigeeAuthImpl(),
        _storage = Storage.localManager,
        uuid = Uuid(),
        analytics = FirebaseAnalytics.instance;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final correlationId = uuid.v4();
    if (options.extra[IS_AUTH_ENABLED] != false) {
      if (REFRESH_TOKEN_CALL_IN_PROGRESS) {
        handler.reject(DioException.connectionError(
            requestOptions: RequestOptions(),
            reason: "Refresh Token Call in Progress"));

        return;
      }
      options.headers["Referrer-Policy"] = "no-referrer";

      /// Read the access Token
      String? accessToken = await _apigeeAuth.accessToken;
      String? userId = await _storage.getItem(key: userID);
      options.extra["USER_ID"] = userId;
      options.headers["userid"] = userId;

      if (accessToken != null) {
        options.headers["Authorization"] = "Bearer $accessToken";
        options.extra[CORRELATION_ID] = correlationId;
        options.headers["x-correlation-id"] = correlationId;
      } else {
        // NotificationCenter().notify(NotificationCentreKey.tokenExpiry.name);

        /// access and refresh tokens are expired
        Logger.log(
            level: FOSLogLevel.info,
            module: "NETWORK",
            message: REFRESH_TOKEN_CALL_IN_PROGRESS
                ? "Refresh Token Call in Progress"
                : "Access and Refresh Token is Null");
        analytics.logEvent(
            name: REFRESH_TOKEN_CALL_IN_PROGRESS
                ? "REFRESH_TOKEN_CALL_IN_PROGRESS"
                : "NETWORK_ERROR_ACCESS_TOKEN_NOT_FOUND",
            parameters: {
              "path": options.uri.toString(),
              "headers": options.headers.toString(),
              "error": "Access and Refresh Token is Null",
              "data": options.data.toString(),
              "user_id": userId ?? "",
            });

        Logger.log(
            level: FOSLogLevel.info,
            module: "NETWORK",
            message:
                "\n\nAPI Request rejected because the access token was null\n\n");
        return handler.reject(DioException.badResponse(
            statusCode: 700,
            requestOptions: options,
            response: Response(
                requestOptions: options, data: "Access Token is Null")));
      }

      if (APPLICATION_ID != null &&
          options.baseUrl !=
              Config.manager
                  .getStringConfig(key: ConfigKeys.collectionBaseUrl)) {
        options.headers["x-session-id"] = APPLICATION_ID;
      }

      if (options.method == "POST" &&
          options.data != null &&
          (options.data as Map<dynamic, dynamic>).isNotEmpty) {
        options.headers["Content-Type"] = "application/json";
      }

      // changes for master sync
      if (_isMasterSyncApi(options)) {
        options.headers["Accept"] = "application/stream";
      } else {
        options.headers["Accept"] = "application/json";
      }

      PackageInfo info = await Helper().getAppVersion();

      options.headers["Version"] = info.version;
      options.headers["OS"] = Platform.operatingSystem;

      Logger.log(
          level: FOSLogLevel.info,
          module: "NETWORK",
          message: "============== API CALL REQUEST ==============");
      Logger.log(
          level: FOSLogLevel.info,
          module: "NETWORK",
          message: options.baseUrl + options.path);
      Logger.log(
          level: FOSLogLevel.debug,
          module: "NETWORK",
          message: "Headers: ${options.headers.toString()}");
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "============== API CALL RESPONSE ==============");
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: response.realUri.toString());
    Logger.log(
        level: FOSLogLevel.info,
        module: "NETWORK",
        message: "Response Status code: ${response.statusCode}");
    super.onResponse(response, handler);
  }

  @visibleForTesting
  AuthorizationInterceptor.fromTest(
      this._apigeeAuth, this._storage, this.uuid, this.analytics);

  bool _isMasterSyncApi(RequestOptions options) {
    List<String> masterSyncPath = [
      "https://fos-content-cache-uat.s3-ap-south-1.amazonaws.com",
      "master-sync/download-static-data",
      "master/api/v1/masters"
    ];
    return masterSyncPath.any((element) => options.path.contains(element));
  }
}
