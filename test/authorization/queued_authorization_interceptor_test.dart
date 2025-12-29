import "dart:io";

import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http_mock_adapter/http_mock_adapter.dart";
import "package:fos_logger/logger.dart";
import "package:mockito/annotations.dart";
import "package:mockito/mockito.dart";
import "package:network/authentication/apigee/apigee_auth.dart";
import "package:network/authorization/queued_authorization_interceptor.dart";
import "package:package_info_plus/package_info_plus.dart";
import "package:storage/storage_manager.dart";
import "package:uuid/uuid.dart";

import "../authentication/apigee/apigee_auth_storage_test.mocks.dart";
import "../encryption/encryption_interceptor_test.mocks.dart";
import "authorization_interceptor_test.mocks.dart";

@GenerateMocks([Uuid, ApigeeAuth])
void main() {
  late QueuedAuthorizationInterceptor authorizationInterceptor;
  late Dio dio;
  late DioAdapter dioAdapter;
  late MockApigeeAuth apigeeAuth;
  late Storage storage;
  late Uuid uuid;

  const path = "https://dummyURL.com";

  setUp(() async {
    WidgetsFlutterBinding.ensureInitialized();
    Logger.setLoggerMock();
    const testMockAuth = "./test/authorization";
    initHiveUsingPath(testMockAuth);
    await createBox("mm-fsl_local_queued");
    storage = MockStorage();
    uuid = MockUuid();
    apigeeAuth = MockApigeeAuth();
    authorizationInterceptor = QueuedAuthorizationInterceptor.fromTest(
        apigeeAuth, storage, uuid, MockFirebaseAnalytics());
    dio = Dio(BaseOptions());
    dio.interceptors.add(authorizationInterceptor);
    dioAdapter = DioAdapter(dio: dio);
    when(uuid.v4())
        .thenAnswer((realInvocation) => "someveryrandomeandlonguuid");
  });

  tearDownAll(() async {
    await closeBox("mm-fsl_local");
  });

  group("Interceptor Test for", () {
    final data = {"status": "success"};

    setUp(() {
      dioAdapter.onGet(
        path,
        (server) => server.reply(
          200,
          data,
          delay: const Duration(seconds: 1),
        ),
      );
    });

    test("auth enabled", () async {
      PackageInfo.setMockInitialValues(appName: "",
          packageName: "fos.package.name",
          version: "1.0",
          buildNumber: "1", buildSignature: "");
      when(storage.getItem(key: "USER_ID")).thenAnswer((value) async => "123");
      when(apigeeAuth.accessToken).thenAnswer((value) => Future.value(""));
      when(uuid.v4())
          .thenAnswer((value) => "a9daae63-b29b-42c5-9b96-ef038e4c03e3");
      final response = await dio.get(path,
          options: Options(extra: {"IS_AUTH_ENABLED": true}));
      final headers = {
        "Referrer-Policy": "no-referrer",
        "userid": "123",
        "Authorization": "Bearer ",
        "Accept": "application/json",
        "x-correlation-id": "a9daae63-b29b-42c5-9b96-ef038e4c03e3",
        "Version": "1.0",
        "OS": Platform.operatingSystem
      };
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: data);
      expect(response.data, expectedResponse.data);
      expect(response.requestOptions.headers, headers);
    });

    test("auth disabled", () async {
      final response = await dio.get(path,
          options: Options(extra: {"IS_AUTH_ENABLED": false}));
      when(apigeeAuth.accessToken).thenAnswer((value) => Future.value(""));
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: data);
      expect(response.data, expectedResponse.data);
      expect(response.requestOptions.headers, {});
    });

    test("auth not given", () async {
      when(storage.getItem(key: "USER_ID")).thenAnswer((value) async => "123");
      when(apigeeAuth.accessToken).thenAnswer((value) => Future.value(""));
      when(uuid.v4())
          .thenAnswer((value) => "a9daae63-b29b-42c5-9b96-ef038e4c03e3");
      final headers = {
        "Referrer-Policy": "no-referrer",
        "userid": "123",
        "Authorization": "Bearer ",
        "Accept": "application/json",
        "x-correlation-id": "a9daae63-b29b-42c5-9b96-ef038e4c03e3",
        "Version": "1.0",
        "OS": Platform.operatingSystem
      };
      final response = await dio.get(path, options: Options(extra: {}));
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: data);
      expect(response.data, expectedResponse.data);
      expect(response.requestOptions.headers, headers);
    });

    test("when access token and refresh token are null", () async {
      when(storage.getItem(key: "USER_ID")).thenAnswer((value) async => "123");
      when(apigeeAuth.accessToken)
          .thenAnswer((value) => Future.value("some token"));
      when(uuid.v4())
          .thenAnswer((value) => "a9daae63-b29b-42c5-9b96-ef038e4c03e3");
      await dio.get(path, options: Options(extra: {"IS_AUTH_ENABLED": true}));
      verify(apigeeAuth.accessToken).called(1);
    });
  });

  group("Interceptor Test for", () {
    setUp(() {
      dioAdapter.onGet(
        path,
        (server) => server.throws(
            700,
            DioException.badResponse(
                statusCode: 700,
                requestOptions: RequestOptions(),
                response: Response(
                    requestOptions: RequestOptions(),
                    data: "Access Token is Null"))),
      );
    });

    test("when access token and refresh token are null", () async {
      when(storage.getItem(key: "USER_ID")).thenAnswer((value) async => "123");
      when(apigeeAuth.accessToken).thenAnswer((value) => Future.value());
      when(uuid.v4())
          .thenAnswer((value) => "a9daae63-b29b-42c5-9b96-ef038e4c03e3");
      try {
        await dio.get(path, options: Options(extra: {"IS_AUTH_ENABLED": true}));
      } on Exception catch (e) {
        debugPrint("Dio exception $e");
      }

      verify(apigeeAuth.accessToken).called(2);
    });
  });
}
