import "dart:convert";
import "dart:io";

import "package:dio/dio.dart";
import "package:firebase_analytics/firebase_analytics.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http_mock_adapter/http_mock_adapter.dart";
import "package:fos_logger/logger.dart";
import "package:mockito/annotations.dart";
import "package:mockito/mockito.dart";
import "package:network/encryption/encryption_interceptor.dart";
import "package:network/error_handler/error_interceptor.dart";

import "../authorization/authorization_interceptor_test.mocks.dart";
import "encryption_interceptor_test.mocks.dart";
import "rsa_keys.dart";

@GenerateMocks([FirebaseAnalytics])
void main() {
  late EncryptionInterceptor encryptionInterceptor;
  late Dio dio;
  late DioAdapter dioAdapter;
  late MockApigeeAuth apigeeAuth;
  const path = "https://dummyURL.com";

  setUpAll(() {
    WidgetsFlutterBinding.ensureInitialized();
    Logger.setLoggerMock();
    encryptionInterceptor = EncryptionInterceptor(
        rsaKey: publicKeyString, analytics: MockFirebaseAnalytics());
    dio = Dio(BaseOptions());
    dio.interceptors.add(encryptionInterceptor);
    apigeeAuth = MockApigeeAuth();
    dio.interceptors.add(ErrorInterceptor.fromTest(
        apigeeAuth: apigeeAuth, analytics: MockFirebaseAnalytics()));
    dioAdapter = DioAdapter(dio: dio, matcher: UrlRequestMatcher());
  });

  group("Interceptor Test for", () {
    final data = {
      "status": "success",
      "responseEncryptedData":
          "55755363664866447a4b45486868776f.AIASJhERt9X7av1cnfM9xvLJVDhDcNHXG2fL6K7fCJa+LRggq9EZbjpkVOXlzE2p"
    };
    final requestData = {"mpin": "1234"};
    setUp(() {
      dioAdapter.onGet(
        path,
        (server) => server.reply(
          200,
          data,
          delay: const Duration(seconds: 1),
        ),
      );
      dioAdapter.onPost(
        path,
        data: {
          "requestEncryptedData":
              " 7578387174777a36484e547668366241.cQQrCnXCHm8QzBY8J+1PPw=="
        },
        (server) => server.reply(
          200,
          data,
          delay: const Duration(seconds: 1),
        ),
      );
    });

    test("crypto enabled", () {
      final response = encryptionInterceptor.cryptoEnabled();
      expect(response, true);
    });

    test("payload encryption get", () async {
      final response = await dio.get(path, options: Options(extra: {}));
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(extra: {}), data: data);
      expect(response.data, expectedResponse.data["responseEncryptedData"]);
    });

    test("payload encryption post", () async {
      final response =
          await dio.post(path, data: requestData, options: Options(extra: {}));
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(extra: {}), data: data);
      expect(response.data, expectedResponse.data["responseEncryptedData"]);
    });

  test("decrypting error response", () async {
      when(apigeeAuth.accessToken).thenAnswer((value) => Future.value(""));
      when(apigeeAuth.accessTokenExpiry)
          .thenAnswer((value) => Future.value(""));
      dioAdapter.onPost(
        path,
        data: {
          "requestEncryptedData":
              "7578387174777a36484e547668366241.cQQrCnXCHm8QzBY8J+1PPw=="
        },
        (server) => server.reply(
          422,
          data,
          delay: const Duration(seconds: 1),
        ),
      );
      final response = await dio.post(path,
          data: requestData,
          options:
              Options(extra: {"aes-key": "36f692d5db9d611a233601f97cfffe15"}));
      Response<dynamic> expectedResponse = Response(
          requestOptions: RequestOptions(
              extra: {"aes-key": "36f692d5db9d611a233601f97cfffe15"}),
          data: data);
      expect(response.data, expectedResponse.data);
    });
  });

  test("Test removing the base64 data logic for null", () {
    final data = encryptionInterceptor.removeBase64DataForLogging(null);
    expect(data, null);
  });

  test("Test removing the document base64 data from payload", () async {
    final file = File("test/resources/test_payload.json");
    final String fileData = await file.readAsString();
    final parsedJson = jsonDecode(fileData);
    final data = encryptionInterceptor.removeBase64DataForLogging(parsedJson);
    expect(data != null, true);
  });

  test("Test removing the document base64 data from payload", () async {
    final file = File("test/resources/test_payload.json");
    final String fileData = await file.readAsString();
    final parsedJson = jsonDecode(fileData);
    Map<dynamic, dynamic> mapData = Map<dynamic, dynamic>.from(parsedJson);
    Map<dynamic, dynamic> data =
        encryptionInterceptor.removeBase64(mapData: mapData, logData: {});
    expect(data["applicantId"], "33bb7a30-1666-4e8d-9f83-b770276efd0f");
  });
}
