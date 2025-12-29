import "dart:io";
import "dart:typed_data";

import "package:config/config.dart";

class MyHttpOverrides extends HttpOverrides {
  final Config configManager;

  MyHttpOverrides() : configManager = Config.manager;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final String sslPublicKey =
        configManager.getStringConfig(key: ConfigKeys.sslPublicKey);
    List<int> utf8CodeUnits = sslPublicKey.codeUnits;
    Uint8List certBytes = Uint8List.fromList(utf8CodeUnits);
    context?.setTrustedCertificatesBytes(certBytes);

    // TODO: Decide "storage.idfy.com" will be fixed for adhar card to allow url to Fetch.
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) =>
              (host.contains("storage.idfy.com"));

    // return super.createHttpClient(context)
    //   ..findProxy = (uri) {
    //     return "PROXY 172.20.10.5:8088;";
    //   }
    //   ..badCertificateCallback =
    //       (X509Certificate cert, String host, int port) => true;
  }
}
