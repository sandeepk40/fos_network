import "dart:async";
import "package:dio/dio.dart";

class RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries;


  RetryInterceptor({
    required this.dio,
    this.maxRetries = 2,
  });

  RequestOptions? requestOptions;
  RequestOptions? lastSDUIOptions;


  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if(options.path.toString().toLowerCase().contains("sdui")){
      lastSDUIOptions= options;
    }
    handler.next(options);
  }

  @override
  Future<void> onResponse(
      Response response, ResponseInterceptorHandler handler) async {
    requestOptions = response.requestOptions;
    handler.next(response);
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
      requestOptions = err.requestOptions;

      handler.next(err);
  }

  bool _shouldRetry(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError ||
        (err.response?.statusCode ?? 0) >= 500;
  }

  Future<void> triggerRetry() async {
    // Retry the API call
    requestOptions?.extra["retryCount"] = (requestOptions?.extra["retryCount"] ?? 0 )  + 1;
    if(requestOptions?.extra["retryCount"] < maxRetries+1) {

      await dio.request(
        requestOptions!.path,
        options: Options(
          method: requestOptions!.method,
          headers: requestOptions!.headers,
          contentType: requestOptions!.contentType,
          responseType: requestOptions!.responseType,
          extra: requestOptions!.extra,
        ),
        data: requestOptions!.data,
        queryParameters: requestOptions!.queryParameters,
      );
      if (lastSDUIOptions != null && !(requestOptions?.path.contains("sdui")?? false)) {
        await dio.request(
          lastSDUIOptions!.path,
          options: Options(
            method: lastSDUIOptions!.method,
            headers: lastSDUIOptions!.headers,
            contentType: lastSDUIOptions!.contentType,
            responseType: lastSDUIOptions!.responseType,
            extra: lastSDUIOptions!.extra,
          ),
          data: lastSDUIOptions!.data,
          queryParameters: lastSDUIOptions!.queryParameters,
        );
      }
    }
  }


}