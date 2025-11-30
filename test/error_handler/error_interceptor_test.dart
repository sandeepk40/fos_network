import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http_mock_adapter/http_mock_adapter.dart";
import "package:fos_logger/logger.dart";
import "package:mockito/mockito.dart";
import "package:network/error_handler/error_interceptor.dart";

import "../authorization/authorization_interceptor_test.mocks.dart";
import "../encryption/encryption_interceptor_test.mocks.dart";

void main() {
  late ErrorInterceptor errorInterceptor;
  late Dio dio;
  late DioAdapter dioAdapter;
  late MockApigeeAuth apigeeAuth;

  const path = "https://dummyURL.com";

  setUpAll(() {
    WidgetsFlutterBinding.ensureInitialized();
    Logger.setLoggerMock();
    apigeeAuth = MockApigeeAuth();
    errorInterceptor = ErrorInterceptor.fromTest(
        apigeeAuth: apigeeAuth, analytics: MockFirebaseAnalytics());
    when(apigeeAuth.accessToken).thenAnswer((value) => Future.value(""));
    when(apigeeAuth.accessTokenExpiry).thenAnswer((value) => Future.value(""));
    dio = Dio(BaseOptions());
    dio.interceptors.add(errorInterceptor);
    dioAdapter = DioAdapter(dio: dio);
  });

  group("Interceptor Test for", () {
    final data = {
      "code": "E10001",
      "messages": ["Invalid Request Body "]
    };
    setUp(() {
      dioAdapter.onGet(
        path,
        (server) => server.reply(
          400,
          data,
          delay: const Duration(seconds: 1),
        ),
      );
    });

    test("400 Bad Request", () async {
      final response = await dio.get(path);
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: data);
      expect(response.data, expectedResponse.data);
    });
  });

  group("Interceptor Test for", () {
    final data = {
      "code": "E10001",
      "messages": ["Invalid Request Body "]
    };
    setUp(() {
      dioAdapter.onGet(
        path,
        (server) => server.reply(
          401,
          data,
          delay: const Duration(seconds: 1),
        ),
      );
    });

    test("401 Authorization Issue", () async {
      final response = await dio.get("${path}1");
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: {
        "status": "interceptor error",
        "errorResponse": {
          "code": "0000",
          "messages": ["No response received from Server"]
        }
      });
      expect(response.data, expectedResponse.data);
    });
  });

  group("Interceptor Test for", () {
    final data = {
      'status': 'interceptor error',
      'errorResponse': {
        'code': '0000',
        'messages': ['No response received from Server']
      }
    };
    setUp(() {
      dioAdapter.onGet(
        path,
        (server) => server.reply(
          500,
          data,
          delay: const Duration(seconds: 1),
        ),
      );
    });

    test("500 Internal Server Error", () async {
      final response = await dio.get("${path}2");
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: data);
      expect(response.data, expectedResponse.data);
    });
  });

  group("Interceptor Test for", () {
    setUp(() {
      dioAdapter.onGet(
        path,
        (server) => {},
      );
    });

    test("Null Response", () async {
      final response = await dio.get("${path}3");
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: {
        "status": "interceptor error",
        "errorResponse": {
          "code": "0000",
          "messages": ["No response received from Server"]
        }
      });
      expect(response.data, expectedResponse.data);
    });
  });
}
