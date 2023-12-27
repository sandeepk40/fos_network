import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";

import "../authorization/authorization_interceptor.dart";
import "../encryption/encryption_interceptor.dart";
import "../error_handler/error_interceptor.dart";
import "firebase_performance_interceptor.dart";

int DEVELOPER_CLICK_COUNT_VALUE = 0;

/// this is used for sapId comparison during SSO login
String USER_ID = "";

class DioClient {
  static DioClient? _dioClient;
  static late Dio _dio;

  factory DioClient() {
    if (_dioClient == null) _dioClient = DioClient._internal();
    return _dioClient!;
  }

  DioClient._internal() {
    var cfg = Config.manager;
    final String baseUrl = cfg.getStringConfig(key: ConfigKeys.baseUrl);
    final String rsaKey = cfg.getStringConfig(key: ConfigKeys.rsaKey);
    final bool isEncryptionEnabled =
        cfg.getBoolConfig(key: ConfigKeys.isEncryptionEnabled);

    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(
            milliseconds: cfg.getIntConfig(key: ConfigKeys.connectTimeOut)),
        receiveTimeout: Duration(
            milliseconds: cfg.getIntConfig(key: ConfigKeys.receiveTimeOut)),
      ),
    );

    _dio.interceptors.add(AuthorizationInterceptor());
    _dio.interceptors.add(EncryptionInterceptor(
        isEncryptionEnabled: isEncryptionEnabled,
        rsaKey: rsaKey,
        analytics: FirebaseAnalytics.instance));
    _dio.interceptors
        .add(ErrorInterceptor(analytics: FirebaseAnalytics.instance));
    _dio.interceptors.add(FirebasePerformanceInterceptor());
  }

  Dio get dio => _dio;

  void dispose() {
    _dio.close();
  }
}
