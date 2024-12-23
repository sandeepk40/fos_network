//import "dart:developer";

import "package:dio/dio.dart";
import "package:firebase_performance/firebase_performance.dart";
import "package:http/http.dart" as http;

class FirebasePerformanceInterceptor extends Interceptor {
  final FirebasePerformance performance = FirebasePerformance.instance;
  late HttpMetric metric;
  late HttpMetric sduiMetric;
  // Trace customApiTrace =
  //     FirebasePerformance.instance.newTrace("custom-api-trace");
  //Trace sduiApiTrace = FirebasePerformance.instance.newTrace("sdui-api-trace");

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    metric = performance.newHttpMetric(
        "${options.baseUrl}${options.path}", HttpMethod.Get);
    // uncomment to get full logs of apis including headers *No decription required. thanks me later!
    // log("firebase api url ${options.baseUrl}${options.path}");
    // log("request query param : ${options.queryParameters}");
    // log("request data : ${options.data}");
    // log("request extra : ${options.extra}");
    try {
      Uri url = Uri.parse(options.baseUrl);

      if (options.path.contains("sdui")) {
        // log("----------------- SDUI API");
        // await sduiApiTrace.start();
        sduiMetric = performance.newHttpMetric(
            "${options.baseUrl}${options.path}", HttpMethod.Get);
        await sduiMetric.start();
        var responseUrl = await http.get(url);
        sduiMetric.responseContentType = responseUrl.headers["content-type"];
        sduiMetric.responsePayloadSize = responseUrl.contentLength;
      }

      //await customApiTrace.start();
      await metric.start();
      var responseUrl = await http.get(url);
      metric.responseContentType = responseUrl.headers["content-type"];
      metric.responsePayloadSize = responseUrl.contentLength;
    } catch (_) {}
    super.onRequest(options, handler);
  }

  @override
  Future<void> onResponse(
      Response response, ResponseInterceptorHandler handler) async {
    super.onResponse(response, handler);
    metric.httpResponseCode = response.statusCode;
    metric
      ..httpResponseCode = response.statusCode
      ..putAttribute("Response", response.data.toString());
    // log("Api Responce **---- ${response.data}");
    await metric.stop();
    //await customApiTrace.stop();
    if (response.requestOptions.path.contains("sdui")) {
      // await sduiApiTrace.stop();
      await sduiMetric.stop();
    }
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    //log("Api Error ## ${err.error}");
    //log(" Error  meessage ## ${err.error}");
    await metric.stop();
    // await customApiTrace.stop();
    if (err.requestOptions.path.contains("sdui")) {
      //  await sduiApiTrace.stop();
      await sduiMetric.stop();
    }
  }
}
