import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";
import "package:logger/logger.dart";
import "package:storage/storage_manager.dart";
import "package:uuid/uuid.dart";

import "../assets/constants.dart";
import "../authentication/apigee/apigee_auth.dart";

class AuthorizationInterceptor extends Interceptor {
  final ApigeeAuth _apigeeAuth;
  final Storage _storage;
  final Uuid uuid;

  AuthorizationInterceptor()
      : _apigeeAuth = ApigeeAuthImpl(),
        _storage = Storage.localManager,
        uuid = Uuid();

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.extra[IS_AUTH_ENABLED] != false) {
      /// Read the access Token
      String? accessToken = await _apigeeAuth.accessToken;
      String? userId = await _storage.getItem(key: userID);
      options.extra["USER_ID"] = userId;

      if (accessToken != null) {
        options.headers["Authorization"] = "Bearer $accessToken";
        options.headers["x-correlation-id"] = uuid.v4();
        options.headers["userId"] = userId;

        /* options.headers = {
          "Authorization": "Bearer $accessToken",
          "x-correlation-id": uuid.v4(),
          // TODO: to move it to consent api
          "userId": userId,
        };*/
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
      this._apigeeAuth, this._storage, this.uuid) {
    AuthorizationInterceptor();
  }

  bool _isMasterSyncApi(RequestOptions options) {
    return options.path.contains("master-sync/download-static-data");
  }
}
