import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";

import "../authorization/authorization_interceptor.dart";
import "../encryption/encryption_interceptor.dart";
import "../error_handler/error_interceptor.dart";
import "../ssl_certificate/ssl_certificate_interceptor.dart";
import "firebase_performance_interceptor.dart";

class MasterSyncDioClient {
  static MasterSyncDioClient? _dioClient;
  static late Dio _dio;
  static late Dio _dynamicMasterDio;

  factory MasterSyncDioClient() {
    _dioClient ??= MasterSyncDioClient._internal();
    return _dioClient!;
  }

  MasterSyncDioClient._internal() {
    var cfg = Config.manager;
    final String baseUrl =
        cfg.getStringConfig(key: ConfigKeys.staticMasterBaseUrl);
    final String dynamicMasterBaseUrl =
        cfg.getStringConfig(key: ConfigKeys.baseUrl);
    final String sslPublicKey =
        cfg.getStringConfig(key: ConfigKeys.sslPublicKey);
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: Duration(
            milliseconds: cfg.getIntConfig(key: ConfigKeys.connectTimeOut)),
        receiveTimeout: Duration(
            milliseconds: cfg.getIntConfig(key: ConfigKeys.receiveTimeOut)),
      ),
    );

    _dynamicMasterDio = Dio(
      BaseOptions(
        baseUrl: dynamicMasterBaseUrl,
        connectTimeout: Duration(
            milliseconds: cfg.getIntConfig(key: ConfigKeys.connectTimeOut)),
        receiveTimeout: Duration(
            milliseconds: cfg.getIntConfig(key: ConfigKeys.receiveTimeOut)),
      ),
    );

    _dio.interceptors.add(SSLCertificateInterceptor(sslKey: sslPublicKey));
    _dio.interceptors.add(AuthorizationInterceptor());
    _dio.interceptors
        .add(ErrorInterceptor(analytics: FirebaseAnalytics.instance));
    _dio.interceptors.add(FirebasePerformanceInterceptor());
    _dynamicMasterDio.interceptors
        .add(SSLCertificateInterceptor(sslKey: sslPublicKey));
    _dynamicMasterDio.interceptors.add(AuthorizationInterceptor());
    _dynamicMasterDio.interceptors
        .add(ErrorInterceptor(analytics: FirebaseAnalytics.instance));
    _dynamicMasterDio.interceptors.add(FirebasePerformanceInterceptor());
  }

  Dio get dio => _dio;

  Dio get dynamicMasterDio => _dynamicMasterDio;

  void dispose() {
    _dio.close();
    _dynamicMasterDio.close();
  }
}
