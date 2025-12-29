import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:flutter/cupertino.dart";
import "package:fos_logger/logger.dart";
import "package:storage/storage_manager.dart";
import "package:uuid/uuid.dart";

import "../assets/constants.dart";
import "../authentication/apigee/apigee_auth.dart";
import "../networkmanager/dio_network_manager.dart";

class InterceptorWithoutAuth extends Interceptor {
  final FirebaseAnalytics analytics;
  final ApigeeAuth _apigeeAuth;
  final Storage _storage;
  final Uuid uuid;

  InterceptorWithoutAuth()
      : _apigeeAuth = ApigeeAuthImpl(),
        _storage = Storage.localManager,
        uuid = Uuid(),
        analytics = FirebaseAnalytics.instance;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.extra[IS_AUTH_ENABLED] != false) {
      if (REFRESH_TOKEN_CALL_IN_PROGRESS) {
        handler.reject(DioException.connectionError(
            requestOptions: RequestOptions(),
            reason: "Refresh Token Call in Progress"));

        return;
      }

      options.headers["Referrer-Policy"] = "no-referrer";
      String? userId = await _storage.getItem(key: userID);
      options.extra["USER_ID"] = userId;

      if (!options.headers.containsKey("Content-Type") && options.method == "POST" &&
          options.data != null &&
          (options.data as Map<dynamic, dynamic>).isNotEmpty) {
        options.headers["Content-Type"] = "application/json";
      }

      // changes for master sync
      if (_isMasterSyncApi(options)) {
        options.headers["Accept"] = "application/stream";
      } else if(!options.headers.containsKey("Accept")) {
        options.headers["Accept"] = "application/json";
      }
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
  InterceptorWithoutAuth.fromTest(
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
