import "dart:io";
import "package:dio/dio.dart";

class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int retries;
  final Duration retryDelay;

  RetryInterceptor({
    required this.dio,
    this.retries = 3,
    this.retryDelay = const Duration(seconds: 2),
  });

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    int attempt = err.requestOptions.extra["retries"] ?? 0;

    if (_shouldRetry(err) && attempt < retries) {
      err.requestOptions.extra["retries"] = attempt + 1;
      await Future.delayed(retryDelay);
      try {
        final response = await dio.fetch(err.requestOptions);
        return handler.resolve(response);
      } catch (e) {
        return handler.next(err); // If still fails, pass on error
      }
    }

    return handler.next(err);
  }

  bool _shouldRetry(DioException err) {
    return (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.connectionError ||
        err.error is SocketException);
  }
}
