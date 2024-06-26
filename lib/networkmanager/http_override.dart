import "dart:io";
import "dart:typed_data";

import "package:config/config.dart";

class MyHttpOverrides extends HttpOverrides {
  final Config configManager;

  MyHttpOverrides() : configManager = Config.manager;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..findProxy = (uri) {
        return "PROXY 192.168.207.170:8088;";
      }
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
