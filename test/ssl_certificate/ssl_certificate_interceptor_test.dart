import "package:dio/dio.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:logger/logger.dart";
import "package:network/ssl_certificate/ssl_certificate_interceptor.dart";
import "package:network/ssl_certificate/ssl_keys.dart";

void main() {
  late SSLCertificateInterceptor sslCertificateInterceptor;
  late Dio dio;
  setUpAll(() {
    WidgetsFlutterBinding.ensureInitialized();
    Logger.setLoggerMock();
    dio = Dio(BaseOptions());
    sslCertificateInterceptor = SSLCertificateInterceptor(sslKey: sslPublicKey);
    dio.interceptors.add(sslCertificateInterceptor);
  });

  test("getRSAKey", () {
    String rsaString = sslCertificateInterceptor.getRSAKey(sslPublicKey);
    String expected =
        "-----BEGIN CERTIFICATE-----\n$sslPublicKey\n-----END CERTIFICATE-----";
    expect(expected, rsaString);
  });
}
