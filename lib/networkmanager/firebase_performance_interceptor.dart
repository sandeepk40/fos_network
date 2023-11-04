import "package:dio/dio.dart";
import "package:firebase_performance/firebase_performance.dart";
import "package:http/http.dart" as http;

class FirebasePerformanceInterceptor extends Interceptor {
  final FirebasePerformance performance = FirebasePerformance.instance;
  late HttpMetric metric;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    metric = performance.newHttpMetric(options.baseUrl, HttpMethod.Get);
    try {
      Uri url = Uri.parse(options.baseUrl);
      var responseUrl = await http.get(url);
      await metric.start();
      metric.responseContentType = responseUrl.headers["Content-Type"];
      metric.responsePayloadSize = responseUrl.contentLength;
    } catch (_) {}
    super.onRequest(options, handler);
  }

  @override
  Future<void> onResponse(
      Response response, ResponseInterceptorHandler handler) async {
    super.onResponse(response, handler);
    metric.httpResponseCode = response.statusCode;
    await metric.stop();
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    await metric.stop();
  }
}
