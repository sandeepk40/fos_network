import "dart:io";

import "package:dio/dio.dart";
import "package:dio/src/adapters/io_adapter.dart";
import "package:flutter/services.dart";

import "../networkmanager/dio_network_manager.dart";

class SSLCertificateInterceptor extends Interceptor {
  late String sslPublicKey;
  SSLCertificateInterceptor({required String sslKey}) : sslPublicKey = sslKey;

  String getRSAKey(String publicKey) {
    return "-----BEGIN CERTIFICATE-----\n$publicKey\n-----END CERTIFICATE-----";
  }

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    String rsaKey = getRSAKey(sslPublicKey);
    List<int> utf8CodeUnits = rsaKey.codeUnits;
    Uint8List uint8List = Uint8List.fromList(utf8CodeUnits);
    (DioClient().dio.httpClientAdapter as IOHttpClientAdapter)
        .createHttpClient = () {
      SecurityContext sc = SecurityContext();
      sc.setTrustedCertificatesBytes(uint8List);
      HttpClient httpClient = HttpClient(context: sc);
      return httpClient;
    };
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // TODO: implement onResponse
    super.onResponse(response, handler);
  }
}
