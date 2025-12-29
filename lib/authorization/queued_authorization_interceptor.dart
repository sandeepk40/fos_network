import "dart:io";

import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:flutter/cupertino.dart";
import "package:fos_logger/logger.dart";
import "package:package_info_plus/package_info_plus.dart";
import "package:storage/storage_manager.dart";
import "package:uuid/uuid.dart";

import "../assets/constants.dart";
import "../auth_events.dart";
import "../authentication/apigee/apigee_auth.dart";
import "../networkmanager/dio_network_manager.dart";
import "../utils/helper.dart";

class QueuedAuthorizationInterceptor extends QueuedInterceptor {
  final FirebaseAnalytics analytics;
  final ApigeeAuth _apigeeAuth;
  final Storage _storage;
  final Uuid uuid;

  QueuedAuthorizationInterceptor()
      : _apigeeAuth = ApigeeAuthImpl(),
        _storage = Storage.localManager,
        uuid = Uuid(),
        analytics = FirebaseAnalytics.instance;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final correlationId = uuid.v4();
    if (options.extra[IS_AUTH_ENABLED] != false) {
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
        /// access and refresh tokens are expired
        Logger.log(
            level: FOSLogLevel.info,
            module: "Queued Auth Interceptor",
            message: "Access and Refresh Token is Null");

        /// Try to get it one more time
        String? accessToken = await _apigeeAuth.accessToken;
        if (accessToken != null) {
          options.headers["Authorization"] = "Bearer $accessToken";
          options.headers["x-correlation-id"] = correlationId;
        } else {
          Logger.log(
              level: FOSLogLevel.info,
              module: "Queued Auth Interceptor",
              message:
                  "\n\nAPI Request rejected because the access token was null\n\n");

          Future.delayed(Duration(seconds: 3)).whenComplete(() {
            triggerAuthEvents("Do_login");
          });
          return handler.reject(DioException.connectionError(
              requestOptions: options,
              reason:
                  "Access Token call didn't succeed; Automaticaly redirecting to login in 3 seconds"));
        }
      }

      if (APPLICATION_ID != null) {
        options.headers["x-session-id"] = APPLICATION_ID;
      }

      if (options.method == "POST" &&
          options.data != null &&
          (options.data as Map<dynamic, dynamic>).isNotEmpty) {
        options.headers["Content-Type"] = "application/json";
      }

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
          module: "Queued Auth Interceptor",
          message: "============== API CALL REQUEST ==============");
      Logger.log(
          level: FOSLogLevel.info,
          module: "Queued Auth Interceptor",
          message:
              "\nCorrelation Id: $correlationId \nURL: ${options.baseUrl}${options.path} \nHeaders: ${options.headers.toString()}");
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);
  }

  bool _isMasterSyncApi(RequestOptions options) {
    List<String> masterSyncPath = [
      "https://fos-content-cache-uat.s3-ap-south-1.amazonaws.com",
      "master-sync/download-static-data",
      "master/api/v1/masters"
    ];
    return masterSyncPath.any((element) => options.path.contains(element));
  }

  @visibleForTesting
  QueuedAuthorizationInterceptor.fromTest(
      this._apigeeAuth, this._storage, this.uuid, this.analytics);
}
