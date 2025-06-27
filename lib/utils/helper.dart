import "package:dio/dio.dart";

class Helper {
  static String getServiceName(DioException err) {
    List<dynamic> pathElements = err.requestOptions.path.split("/");
    return "Affected Service - ${pathElements.first}";
  }
}
