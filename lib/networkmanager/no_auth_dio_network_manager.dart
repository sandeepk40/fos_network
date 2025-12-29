import "package:config/config.dart";
import "package:dio/dio.dart";
import "package:dynatrace_flutter_plugin_dio/dynatrace_flutter_plugin_dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";

import "../authorization/authorization_interceptor.dart";
import "../authorization/interceptor_without_auth.dart";
import "../authorization/queued_authorization_interceptor.dart";
import "../encryption/encryption_interceptor.dart";
import "../error_handler/error_interceptor.dart";
import "../network.dart";
import "firebase_performance_interceptor.dart";
import "network_interceptor.dart";
import "request_queue_interceptor.dart";

class NoAuthDioClient {
  static NoAuthDioClient? _noAuthDioClient;
  static late Dio _dio;
  late RequestOptions _requestOptions;

  factory NoAuthDioClient() {
    _noAuthDioClient ??= NoAuthDioClient._internal();

    return _noAuthDioClient!;
  }

  NoAuthDioClient._internal() {
    var cfg = Config.manager;
    final String baseUrl = cfg.getStringConfig(key: ConfigKeys.apigeeHostName);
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
    _dio.interceptors.add(InterceptorWithoutAuth());
    _dio.interceptors.add(NetworkInterceptor());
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
