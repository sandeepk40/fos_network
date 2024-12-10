import "dart:io";
import "dart:typed_data";

import "package:config/config.dart";

class MyHttpOverrides extends HttpOverrides {
  final Config configManager;

  MyHttpOverrides() : configManager = Config.manager;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
     // final String sslPublicKey =
     //     configManager.getStringConfig(key: ConfigKeys.sslPublicKey);
     //  List<int> utf8CodeUnits = sslPublicKey.codeUnits;
     //  Uint8List certBytes = Uint8List.fromList(utf8CodeUnits);
     //  context?.setTrustedCertificatesBytes(certBytes);
     //  return super.createHttpClient(context);

   return super.createHttpClient(context)
      ..findProxy = (uri) {
        return "PROXY 192.168.29.73:8088;";
      }
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
