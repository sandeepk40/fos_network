import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";

import "../authorization/authorization_interceptor.dart";
import "../error_handler/error_interceptor.dart";
import "firebase_performance_interceptor.dart";

class MasterSyncDioClient {
  static MasterSyncDioClient? _dioClient;
  static late Dio _dio;

  factory MasterSyncDioClient() {
    if (_dioClient == null) _dioClient = MasterSyncDioClient._internal();
    return _dioClient!;
  }

  MasterSyncDioClient._internal() {
    var cfg = Config.manager;
    late String baseUrl;

    baseUrl = cfg.get(ConfigKeys.staticMasterBaseUrl);
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(
            milliseconds: int.parse(cfg.get(ConfigKeys.connectTimeOut))),
        receiveTimeout: Duration(
            milliseconds: int.parse(cfg.get(ConfigKeys.receiveTimeOut))),
      ),
    );

    _dio.interceptors.add(AuthorizationInterceptor());
    _dio.interceptors
        .add(ErrorInterceptor(analytics: FirebaseAnalytics.instance));
    _dio.interceptors.add(FirebasePerformanceInterceptor());
  }

  Dio get dio => _dio;

  void dispose() {
    _dio.close();
  }
}
