import "dart:io";

import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_dotenv/flutter_dotenv.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http_mock_adapter/http_mock_adapter.dart";
import "package:logger/logger.dart";
import "package:mockito/annotations.dart";
import "package:mockito/mockito.dart";
import "package:network/authentication/apigee/apigee_auth.dart";
import "package:network/authentication/model/user_info_model.dart";
import "package:network/authorization/authorization_interceptor.dart";
import "package:storage/storage_manager.dart";
import "package:uuid/uuid.dart";

import "../authentication/apigee/apigee_auth_storage_test.mocks.dart";
import "authorization_interceptor_test.mocks.dart";

@GenerateMocks([Uuid])
void main() {
  late AuthorizationInterceptor authorizationInterceptor;
  late Dio dio;
  late DioAdapter dioAdapter;
  late Storage storage;
  late Uuid uuid;

  const path = "https://dummyURL.com";

  setUpAll(() async {
    WidgetsFlutterBinding.ensureInitialized();
    Logger.setLoggerMock();
    const testMockAuth = "./test/authorization";
    initHiveUsingPath(testMockAuth);
    await createBox("mm-fsl_local");
    dotenv.testLoad(
        fileInput:
            File("test/authentication/apigee/test.env").readAsStringSync());
    storage = MockStorage();
    uuid = MockUuid();
    authorizationInterceptor =
        AuthorizationInterceptor.fromTest(MockApigeeAuth(), storage, uuid);
    dio = Dio(BaseOptions());
    dio.interceptors.add(authorizationInterceptor);
    dioAdapter = DioAdapter(dio: dio);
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
      when(storage.getItem(key: "USER_ID")).thenAnswer((value) async => "123");
      when(uuid.v4())
          .thenAnswer((value) => "a9daae63-b29b-42c5-9b96-ef038e4c03e3");
      final response = await dio.get(path,
          options: Options(extra: {"IS_AUTH_ENABLED": true}));
      final headers = {
        "Authorization": "Bearer ",
        "Accept": "application/json",
        "x-correlation-id": "a9daae63-b29b-42c5-9b96-ef038e4c03e3",
      };
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: data);
      expect(response.data, expectedResponse.data);
      expect(response.requestOptions.headers, headers);
    });

    test("auth disabled", () async {
      final response = await dio.get(path,
          options: Options(extra: {"IS_AUTH_ENABLED": false}));
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: data);
      expect(response.data, expectedResponse.data);
      expect(response.requestOptions.headers, {});
    });

    test("auth not given", () async {
      when(storage.getItem(key: "USER_ID")).thenAnswer((value) async => "123");
      when(uuid.v4())
          .thenAnswer((value) => "a9daae63-b29b-42c5-9b96-ef038e4c03e3");
      final headers = {
        "Authorization": "Bearer ",
        "Accept": "application/json",
        "x-correlation-id": "a9daae63-b29b-42c5-9b96-ef038e4c03e3",
      };
      final response = await dio.get(path, options: Options(extra: {}));
      Response<dynamic> expectedResponse =
          Response(requestOptions: RequestOptions(), data: data);
      expect(response.data, expectedResponse.data);
      expect(response.requestOptions.headers, headers);
    });
  });
}

class MockApigeeAuth implements ApigeeAuth {
  @override
  Future<String?> get accessToken => Future.value("");
  @override
  Future<bool> get isLoggedIn => Future.value(true);

  @override
  Future<UserInfoModel> generateAccessToken(
      {required String authCode, required String sapId}) {
    return Future.value(UserInfoModel(email: "", name: "", sub: ""));
  }
}
