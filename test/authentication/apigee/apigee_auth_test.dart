import "dart:convert";

import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:http_mock_adapter/http_mock_adapter.dart";
import "package:logger/logger.dart";
import "package:mockito/annotations.dart";
import "package:mockito/mockito.dart";
import "package:network/assets/constants.dart";
import "package:network/authentication/apigee/apigee_auth.dart";
import "package:network/authentication/apigee/apigee_auth_model.dart";
import "package:network/authentication/apigee/apigee_auth_storage.dart";
import "package:network/authentication/jwt_verifier/jwt_verifier.dart";
import "package:network/authentication/model/jwt_failure_model.dart";
import "package:network/authentication/model/user_info_model.dart";
import "package:network/endpoints/login/models/generate_access_token_resp.dart";
import "package:storage/storage_manager.dart";

import "apigee_auth_test.mocks.dart" as jwt_mock;
import "apigee_test.mocks.dart";

@GenerateMocks([Storage, JWTVerifier])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ApigeeAuthImpl apigeeAuth;
  late Storage secureStorage;
  late Dio dio;
  late DioAdapter dioAdapter;
  late jwt_mock.MockJWTVerifier mockJWTVerifier;
  final idToken =
      "eyJhbGciOiJSUzI1NiIsImtpZCI6InB1YmxpYzoyM2QxODcwZC1iNDA4LTQyMTAtYmI4Mi1kMmNmNWE1NWQ3YmQiLCJ0eXAiOiJKV1QifQ.eyJVUE4iOiIwMDAwMDAwNyIsImF0X2hhc2giOiJ0ODlHTVhtZmZaUURIaDFpZUtxcEZnIiwiYXVkIjpbIlJBTkRPTSJdLCJhdXRoX3RpbWUiOjE2OTQ2MDE1MjMsImVtYWlsIjoiaGVsbG9ARXhhbXBsZS5jb20iLCJleHAiOjE2OTQ2MDUxNDAsImlhdCI6MTY5NDYwMTU0MCwiaXNzIjoiaHR0cHM6Ly9zb21lUmFuZG9tVVJMLmNvbSIsImp0aSI6ImQ5ZmY3Yzg0LTM5NTktNDZjYy05MmIyLThiZTU3YWJlYTBjZCIsIm5hbWUiOiJJVFMgSkFNRVMgQk9ORCIsIm5vbmNlIjoiMzk0MTUwNjQtMGRkZS00NDcxLThkNzctNDk2NjlkYTA0MTVjIiwicHJlZmVycmVkX3VzZXJuYW1lIjoiMDAwMDAwMDciLCJyYXQiOjE2OTQ2MDE1MjEsInNpZCI6IjQ1MjRjNzZmLWViYTQtNDhmMi1iZGNkLWI0YmJkY2QyMjM4ZSIsInN1YiI6IjAwMDAwMDA3IiwidW5pcXVlX25hbWUiOiI2NDUxODIxMTEyY2IzOWYyMDdhOTRiYzIiLCJ1cG4iOiIwMDAwMDAwMDA3In0=.aa_VssNEa6iJ9agK9wLA51G-wXvtCCK7Jhmtoske-JVXLpeRHKQVP7sJUdOVB0idAkT2i8Eitp7lqRwJLniONp0Xfhw5L76TLtVQBum25ZpltQcHWnINrafkE9XVT-PtUNJJ4XBsZ3mPrOVpBDKLBOOi6pZw7JxLsTE86rynQILLRb_oeoTwx-h0cA1rysjesdtbEA5QkJ1vQ3QfsE8hUZay2Kul6bQKxs2oGZ3KzxR1uBTj-AoLpebx87LSvNtImaNatVYCpBaZHhKnSjntI0WOSgosGPHIe2aeu9ZZ6fo7r7jFFZSRvUfvG14sgSPNUE6uRnycac9i5LUuAMhWIIPG-eXsrTK3R8YeV8uxiwa1Ejjv4iv9zqobH3OJLQ-99GKyJC6UF_AK7TgaRFP8PSuDzec_Ao7h9Ta6uyuwbqlKcBemRW1qZUjaba-VjEZVBhp76F-6XU8t1qVx0xvN2RTvj7wkcDUSJaiIGbG5Lk2AwtYBODKCo_aZs7RwqhV5Amgd8YoJk7-d5LqZDCjIlFGmxc-h76oFqwrmMlHeNViyRJmBJLfa0TDvmvDuRHd0cEmitzMGKg-NdQ-Gcq79jtZ9qxrGv-dkcx5I4G4u9oNKekmyzJTok9VemyF2a9473LizJh1Ddr6CI2cCIzd9QmLNH3-aDuW0Rx4msNecUzQ";
  final jsonAPIResponse = {
    "refresh_token_expires_in": 86399,
    "refresh_token_status": "approved",
    "old_access_token_life_time": "",
    "sessionid": "aVeryVeryRandomSessionId",
    "token_type": "Bearer",
    "issued_at": "00000000000",
    "access_token": "someRandomAccessToken",
    "refresh_token": "someRandomRefreshToken",
    "application_name": "aVeryVeryRandomizedApplicationName",
    "scope": "thisIsARandomProfile",
    "refresh_token_issued_at": "1692182250093",
    "expires_in": 1799,
    "refresh_count": "0",
    "status": "approved",
    "id_token": idToken,
  };

  setUpAll(() async {
    WidgetsFlutterBinding.ensureInitialized();
    Logger.setLoggerMock();
    const testMockStorage = "./test/authentication/apigee";
    initHiveUsingPath(testMockStorage);
    await createBox("mm-fsl_local");
    dio = Dio(BaseOptions());
    dioAdapter = DioAdapter(dio: dio);
    secureStorage = MockStorage();
    mockJWTVerifier = jwt_mock.MockJWTVerifier();
    when(secureStorage.getItem(key: accessTokenKey))
        .thenAnswer((value) async => "SomeAccessToken");
    when(secureStorage.getItem(key: accessTokenExpiryInMsKey)).thenAnswer(
        (value) async => DateTime.now().millisecondsSinceEpoch.toString());
    when(secureStorage.getItem(key: refreshTokenKey))
        .thenAnswer((value) async => "SomeRefreshToken");

    when(secureStorage.getItem(key: refreshTokenExpiryInMsKey)).thenAnswer(
        (value) async => DateTime.now().millisecondsSinceEpoch.toString());
    ApigeeAuthStorageImpl apigeeAuthStorageImpl =
        ApigeeAuthStorageImpl(secureStorage);
    apigeeAuth = ApigeeAuthImpl.fromTest(
        apigeeAuthStorageImpl,
        "_clientId",
        "_clientSecret",
        "_hostName",
        secureStorage,
        dio,
        300,
        "_jwtPublicKey",
        mockJWTVerifier);
    when(mockJWTVerifier.verifyTokenSignature(
            token: idToken, jwtPublicKey: "_jwtPublicKey"))
        .thenAnswer((realInvocation) => true);
  });

  tearDownAll(() async {
    await closeBox("mm-fsl_local");
  });

  group("APIGEE Auth", () {
    setUpAll(() async {
      dioAdapter.onPost(
        "/oauth/oidc/v1/token",
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Basic X2NsaWVudElkOl9jbGllbnRTZWNyZXQ=",
          "content-length": 80
        },
        data: {
          "code": 123,
          "grant_type": "authorization_code",
          "redirect_uri": "mffos://login-callback"
        },
        (server) => server.reply(
          200,
          jsonEncode(jsonAPIResponse),
          delay: const Duration(seconds: 1),
        ),
      );

      dioAdapter.onPost(
        "/oauth/oidc/v1/refreshAccessToken",
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Basic X2NsaWVudElkOl9jbGllbnRTZWNyZXQ=",
          "content-length": 61
        },
        data: {
          "grant_type": "refresh_token",
          "refresh_token": "someRandomRefreshToken"
        },
        (server) => server.reply(
          200,
          jsonEncode(jsonAPIResponse),
          delay: const Duration(seconds: 1),
        ),
      );
    });

    test("should generate access token", () async {
      final result = await apigeeAuth.generateAccessToken(
        authCode: "123",
        sapId: "00000007",
      );
      expect(result, isA<UserInfoModel>());
    });

    test("user info model toJson - for test coverage", () async {
      UserInfoModel userInfoModel = UserInfoModel(
          name: "James Bond", email: "007@mi6.com", sub: "no idea");
      final json = userInfoModel.toJson();
      expect(json, isA<Map>());
    });

    test("clear token works as expected", () async {
      apigeeAuth.clearTokens();
      verify(secureStorage.deleteItem(key: accessTokenKey)).called(1);
      verify(secureStorage.deleteItem(key: accessTokenExpiryInMsKey)).called(1);
      verify(secureStorage.deleteItem(key: refreshTokenKey)).called(1);
      verify(secureStorage.deleteItem(key: refreshTokenExpiryInMsKey))
          .called(1);
    });

    test("should not generate access token when there is exception", () async {
      dioAdapter.onPost(
        "/oauth/oidc/v1/token",
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Basic X2NsaWVudElkOl9jbGllbnRTZWNyZXQ=",
          "content-length": 80
        },
        data: {
          "code": 123,
          "grant_type": "authorization_code",
          "redirect_uri": "mffos://login-callback"
        },
        (server) => server.reply(
          200,
          throwsException,
          delay: const Duration(seconds: 1),
        ),
      );
      final result = await apigeeAuth.generateAccessToken(
        authCode: "123",
        sapId: "000000007",
      );

      expect(result, null);
    });

    test("should regenerate access token from refresh token", () async {
      GenerateAccessTokenResp apiResponse =
          GenerateAccessTokenResp.fromJson(jsonAPIResponse);
      ApigeeAuthModel apigeeAuthModel =
          ApigeeAuthModel.fromAPIResponse(apiResponse: apiResponse);
      final result = await apigeeAuth.generateAccessTokenFromRefreshToken(
          apigeeAuthModel: apigeeAuthModel);

      expect(result, apiResponse);
      expect(apiResponse.hashCode, isA<int>());
    });

    test("test for Apigee exception", () async {
      final result =
          await apigeeAuth.generateAccessTokenFromApigeeDev(sapId: "1234");
      expect(result, null);
    });
  });

  group("test for ", () {
    test("valid SAP ID", () async {
      GenerateAccessTokenResp apiResponse =
          GenerateAccessTokenResp.fromJson(jsonAPIResponse);
      final result = apigeeAuth.validateSAPId(apiResponse, "00000007");

      expect(result, isA<UserInfoModel>());
    });

    test("invalid SAP ID", () async {
      GenerateAccessTokenResp apiResponse =
          GenerateAccessTokenResp.fromJson(jsonAPIResponse);
      final result = apigeeAuth.validateSAPId(apiResponse, "0000007");

      expect(result, null);
    });
  });

  group("URL Test ", () {
    test("should return a valid Generate URL Path", () async {
      final result = apigeeAuth.url(TokenMethod.generate);
      expect(result, "/oauth/oidc/v1/token");
    });
    test("should return a valid Generate URL Path", () async {
      final result = apigeeAuth.url(TokenMethod.revoke);
      expect(result, "/oauth/oidc/v1/revokeToken");
    });
    test("should return a valid Generate URL Path", () async {
      final result = apigeeAuth.url(TokenMethod.validate);
      expect(result, "/oauth/oidc/v1/validate");
    });
    test("should return a valid ReGenerate URL Path", () async {
      final result = apigeeAuth.url(TokenMethod.regenerate);
      expect(result, "/oauth/oidc/v1/refreshAccessToken");
    });
  });

  group("test for isLoggedIn", () {
    setUpAll(() {
      dioAdapter.onPost(
        "/oauth/oidc/v1/refreshAccessToken",
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Basic X2NsaWVudElkOl9jbGllbnRTZWNyZXQ=",
          "content-length": 55
        },
        data: {
          "grant_type": "refresh_token",
          "refresh_token": "SomeRefreshToken"
        },
        (server) => server.reply(
          200,
          jsonEncode(jsonAPIResponse),
          delay: const Duration(seconds: 1),
        ),
      );
    });

    test("when refresh and access token are expired", () async {
      final result = await apigeeAuth.isLoggedIn;
      expect(result, false);
    });

    test("access token when refresh and access token are expired", () async {
      final result = await apigeeAuth.accessToken;
      expect(result, null);
    });

    test("when access token and refresh token is valid", () async {
      when(secureStorage.getItem(key: accessTokenKey))
          .thenAnswer((value) async => "SomeAccessToken");
      when(secureStorage.getItem(key: accessTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now()
              .add(Duration(minutes: 30))
              .millisecondsSinceEpoch
              .toString());
      when(secureStorage.getItem(key: refreshTokenKey))
          .thenAnswer((value) async => "SomeRefreshToken");
      when(secureStorage.getItem(key: refreshTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now()
              .add(Duration(days: 1))
              .millisecondsSinceEpoch
              .toString());
      ApigeeAuthStorageImpl apigeeAuthStorageImpl =
          ApigeeAuthStorageImpl(secureStorage);

      apigeeAuth = ApigeeAuthImpl.fromTest(
          apigeeAuthStorageImpl,
          "_clientId",
          "_clientSecret",
          "_hostName",
          secureStorage,
          dio,
          300,
          "_jwtPublicKey",
          mockJWTVerifier);
      final result = await apigeeAuth.isLoggedIn;
      final tokenExpiry = await apigeeAuth.accessTokenExpiry;
      expect(result, true);
      expect(tokenExpiry, isNotNull);
    });

    test("when access token is invalid but refresh token is valid", () async {
      when(secureStorage.getItem(key: accessTokenKey))
          .thenAnswer((value) async => "SomeAccessToken");
      when(secureStorage.getItem(key: accessTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now().millisecondsSinceEpoch.toString());
      when(secureStorage.getItem(key: refreshTokenKey))
          .thenAnswer((value) async => "SomeRefreshToken");
      when(secureStorage.getItem(key: refreshTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now()
              .add(Duration(days: 1))
              .millisecondsSinceEpoch
              .toString());
      ApigeeAuthStorageImpl apigeeAuthStorageImpl =
          ApigeeAuthStorageImpl(secureStorage);

      apigeeAuth = ApigeeAuthImpl.fromTest(
          apigeeAuthStorageImpl,
          "_clientId",
          "_clientSecret",
          "_hostName",
          secureStorage,
          dio,
          300,
          "_jwtPublicKey",
          mockJWTVerifier);
      final result = await apigeeAuth.isLoggedIn;
      expect(result, true);
    });
  });

  group("test for getAccessToken", () {
    setUpAll(() {
      dioAdapter.onPost(
        "/oauth/oidc/v1/token",
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Basic X2NsaWVudElkOl9jbGllbnRTZWNyZXQ=",
          "content-length": 80
        },
        data: {
          "code": 123,
          "grant_type": "authorization_code",
          "redirect_uri": "mffos://login-callback"
        },
        (server) => server.reply(
          200,
          jsonEncode(jsonAPIResponse),
          delay: const Duration(seconds: 1),
        ),
      );

      dioAdapter.onPost(
        "/oauth/oidc/v1/refreshAccessToken",
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Basic X2NsaWVudElkOl9jbGllbnRTZWNyZXQ=",
          "content-length": 55
        },
        data: {
          "grant_type": "refresh_token",
          "refresh_token": "SomeRefreshToken"
        },
        (server) => server.reply(
          200,
          jsonEncode(jsonAPIResponse),
          delay: const Duration(seconds: 1),
        ),
      );
    });

    test("when access token and refresh token is valid", () async {
      when(secureStorage.getItem(key: accessTokenKey))
          .thenAnswer((value) async => "SomeAccessToken");
      when(secureStorage.getItem(key: accessTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now()
              .add(Duration(minutes: 30))
              .millisecondsSinceEpoch
              .toString());
      when(secureStorage.getItem(key: refreshTokenKey))
          .thenAnswer((value) async => "SomeRefreshToken");
      when(secureStorage.getItem(key: refreshTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now()
              .add(Duration(days: 1))
              .millisecondsSinceEpoch
              .toString());
      ApigeeAuthStorageImpl apigeeAuthStorageImpl =
          ApigeeAuthStorageImpl(secureStorage);

      apigeeAuth = ApigeeAuthImpl.fromTest(
          apigeeAuthStorageImpl,
          "_clientId",
          "_clientSecret",
          "_hostName",
          secureStorage,
          dio,
          300,
          "_jwtPublicKey",
          mockJWTVerifier);
      final result = await apigeeAuth.accessToken;
      expect(result, "SomeAccessToken");
    });

    test("when access token is expired but refresh token is valid", () async {
      when(secureStorage.getItem(key: accessTokenKey))
          .thenAnswer((value) async => "SomeAccessToken");
      when(secureStorage.getItem(key: accessTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now().millisecondsSinceEpoch.toString());
      when(secureStorage.getItem(key: refreshTokenKey))
          .thenAnswer((value) async => "SomeRefreshToken");
      when(secureStorage.getItem(key: refreshTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now()
              .add(Duration(days: 1))
              .millisecondsSinceEpoch
              .toString());
      ApigeeAuthStorageImpl apigeeAuthStorageImpl =
          ApigeeAuthStorageImpl(secureStorage);

      apigeeAuth = ApigeeAuthImpl.fromTest(
          apigeeAuthStorageImpl,
          "_clientId",
          "_clientSecret",
          "_hostName",
          secureStorage,
          dio,
          300,
          "_jwtPublicKey",
          mockJWTVerifier);
      final result = await apigeeAuth.accessToken;
      expect(result, "someRandomAccessToken");
    });

    test(
        "when access token is expired but refresh token is valid, but api throws exception",
        () async {
      dioAdapter.onPost(
        "/oauth/oidc/v1/refreshAccessToken",
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/x-www-form-urlencoded",
          "Authorization": "Basic X2NsaWVudElkOl9jbGllbnRTZWNyZXQ=",
          "content-length": 55
        },
        data: {
          "grant_type": "refresh_token",
          "refresh_token": "SomeRefreshToken"
        },
        (server) => server.reply(
          200,
          throwsException,
          delay: const Duration(seconds: 1),
        ),
      );
      when(secureStorage.getItem(key: accessTokenKey))
          .thenAnswer((value) async => "SomeAccessToken");
      when(secureStorage.getItem(key: accessTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now().millisecondsSinceEpoch.toString());
      when(secureStorage.getItem(key: refreshTokenKey))
          .thenAnswer((value) async => "SomeRefreshToken");
      when(secureStorage.getItem(key: refreshTokenExpiryInMsKey)).thenAnswer(
          (value) async => DateTime.now()
              .add(Duration(days: 1))
              .millisecondsSinceEpoch
              .toString());
      ApigeeAuthStorageImpl apigeeAuthStorageImpl =
          ApigeeAuthStorageImpl(secureStorage);

      apigeeAuth = ApigeeAuthImpl.fromTest(
          apigeeAuthStorageImpl,
          "_clientId",
          "_clientSecret",
          "_hostName",
          secureStorage,
          dio,
          300,
          "_jwtPublicKey",
          mockJWTVerifier);
      final result = await apigeeAuth.accessToken;
      expect(result, null);
    });
  });

  group("test for revoking token", () {
    test("when refresh token is revoked", () async {
      ApigeeAuthStorageImpl apigeeAuthStorageImpl =
          ApigeeAuthStorageImpl(secureStorage);

      apigeeAuth = ApigeeAuthImpl.fromTest(
          apigeeAuthStorageImpl,
          "_clientId",
          "_clientSecret",
          "_hostName",
          secureStorage,
          dio,
          300,
          "_jwtPublicKey",
          mockJWTVerifier);

      await apigeeAuth.revokeRefreshToken(refreshToken: "SomeRefreshToken");
    });

    test("when access token is revoked", () async {
      ApigeeAuthStorageImpl apigeeAuthStorageImpl =
          ApigeeAuthStorageImpl(secureStorage);

      apigeeAuth = ApigeeAuthImpl.fromTest(
          apigeeAuthStorageImpl,
          "_clientId",
          "_clientSecret",
          "_hostName",
          secureStorage,
          dio,
          300,
          "_jwtPublicKey",
          mockJWTVerifier);

      await apigeeAuth.revokeAccessToken(accessToken: "someRandomAccessToken");
    });
  });

  test("Test refresh token", () async {
    when(secureStorage.getItem(key: accessTokenExpiryInMsKey)).thenAnswer(
        (value) async => DateTime.now()
            .add(Duration(minutes: 30))
            .millisecondsSinceEpoch
            .toString());
    when(secureStorage.getItem(key: refreshTokenKey))
        .thenAnswer((value) async => "SomeRefreshToken");
    when(secureStorage.getItem(key: refreshTokenExpiryInMsKey)).thenAnswer(
        (value) async => DateTime.now()
            .add(Duration(days: 1))
            .millisecondsSinceEpoch
            .toString());
    ApigeeAuthStorageImpl apigeeAuthStorageImpl =
        ApigeeAuthStorageImpl(secureStorage);

    apigeeAuth = ApigeeAuthImpl.fromTest(
        apigeeAuthStorageImpl,
        "_clientId",
        "_clientSecret",
        "_hostName",
        secureStorage,
        dio,
        300,
        "_jwtPublicKey",
        mockJWTVerifier);
    final refreshToken = await apigeeAuth.refreshToken;
    expect(refreshToken, isNotNull);
    expect(refreshToken, "SomeRefreshToken");
  });
  group("Test when Jwt signature is not verified then", () {
    test(" - should not generate and save access token", () async {
      when(mockJWTVerifier.verifyTokenSignature(
              token: idToken, jwtPublicKey: "_jwtPublicKey"))
          .thenAnswer((realInvocation) => false);
      final UserInfoModel? result = await apigeeAuth.generateAccessToken(
        authCode: "123",
        sapId: "00000007",
      );
      expect(result?.name, null);
      expect(result is JWTFailureModel, true);
    });
    test("- should not regenerate access token from refresh token", () async {
      when(mockJWTVerifier.verifyTokenSignature(
              token: idToken, jwtPublicKey: "_jwtPublicKey"))
          .thenAnswer((realInvocation) => false);
      GenerateAccessTokenResp apiResponse =
          GenerateAccessTokenResp.fromJson(jsonAPIResponse);
      ApigeeAuthModel apigeeAuthModel =
          ApigeeAuthModel.fromAPIResponse(apiResponse: apiResponse);
      final result = await apigeeAuth.generateAccessTokenFromRefreshToken(
          apigeeAuthModel: apigeeAuthModel);
      expect(result, null);
    });
  });
}
