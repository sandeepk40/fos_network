import "package:dio/dio.dart";
import "package:package_info_plus/package_info_plus.dart";

class Helper {
  static String getServiceName(DioException err) {
    List<dynamic> pathElements = err.requestOptions.path.split("/");
    return "Affected Service - ${pathElements.first}";
  }

  Future<PackageInfo> getAppVersion() async {
    return PackageInfo.fromPlatform();
  }
}
