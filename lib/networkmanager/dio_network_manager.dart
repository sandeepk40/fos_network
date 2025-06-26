import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:dynatrace_flutter_plugin_dio/dynatrace_flutter_plugin_dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";

import "../authorization/authorization_interceptor.dart";
import "../authorization/queued_authorization_interceptor.dart";
import "../encryption/encryption_interceptor.dart";
import "../error_handler/error_interceptor.dart";
import "../network.dart";
import "firebase_performance_interceptor.dart";
import "network_interceptor.dart";
import "request_queue_interceptor.dart";

/// this is used for sapId comparison during SSO login
String USER_ID = "";
bool REFRESH_TOKEN_CALL_IN_PROGRESS = false;
String? APPLICATION_ID;

class DioClient {
  static DioClient? _dioClient;
  static late Dio _dio;
  late bool isNewAuthInterceptorEnabled = false;
  late RequestOptions _requestOptions;

  factory DioClient() {
    _dioClient ??= DioClient._internal();

    return _dioClient!;
  }

  DioClient._internal() {
    var cfg = Config.manager;
    isNewAuthInterceptorEnabled =
        cfg.getBoolConfig(key: ConfigKeys.enableQueuedAuthInterceptor);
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
    _dio.instrument();
    _dio.interceptors.add(NetworkInterceptor());
    if (isNewAuthInterceptorEnabled) {
      _dio.interceptors.add(QueuedAuthorizationInterceptor());
    } else {
      _dio.interceptors.add(AuthorizationInterceptor());
    }
    _dio.interceptors.add(EncryptionInterceptor(
        isEncryptionEnabled: isEncryptionEnabled,
        rsaKey: rsaKey,
        analytics: FirebaseAnalytics.instance));
    _dio.interceptors.add(RequestQueueInterceptor());
    _dio.interceptors
        .add(ErrorInterceptor(analytics: FirebaseAnalytics.instance));
    _dio.interceptors.add(FirebasePerformanceInterceptor());
    // _dio.interceptors.add(RequestQueueInterceptor());
    _dio.interceptors.add(RetryInterceptor(dio: _dio));
  }

  Dio get dio => _dio;

  RequestOptions get requestOptions => _requestOptions;

  void dispose() {
    _dio.close();
  }
}
