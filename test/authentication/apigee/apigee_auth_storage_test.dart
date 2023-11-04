import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mockito/annotations.dart";
import "package:mockito/mockito.dart";
import "package:network/assets/constants.dart";
import "package:network/authentication/apigee/apigee_auth_model.dart";
import "package:network/authentication/apigee/apigee_auth_storage.dart";
import "package:network/endpoints/login/models/generate_access_token_resp.dart";
import "package:storage/storage.dart";

import "apigee_auth_storage_test.mocks.dart";

@GenerateMocks([Storage])
void main() {
  late ApigeeAuthStorageImpl apigeeAuthStorageImpl;
  late Storage secureStorage;

  String accessToken = "SomeAccessToken";
  String accessTokenExpiryInMs =
      DateTime.now().millisecondsSinceEpoch.toString();
  String refreshToken = "SomeRefreshToken";
  String refreshTokenExpiryInMs =
      DateTime.now().millisecondsSinceEpoch.toString();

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
    "id_token":
        "thisIsARandomIdTokenthisIsARandomIdTokenthisIsARandomIdTokenthisIsARandomIdTokenthisIsARandomIdTokenthisIsARandomIdToken",
  };

  setUpAll(() {
    secureStorage = MockStorage();
    when(secureStorage.getItem(key: accessTokenKey))
        .thenAnswer((value) async => accessToken);
    when(secureStorage.getItem(key: accessTokenExpiryInMsKey))
        .thenAnswer((value) async => accessTokenExpiryInMs);

    when(secureStorage.getItem(key: refreshTokenKey))
        .thenAnswer((value) async => refreshToken);
    when(secureStorage.getItem(key: refreshTokenExpiryInMsKey))
        .thenAnswer((value) async => refreshTokenExpiryInMs);

    when(secureStorage.setItem(key: accessTokenKey, value: anyNamed("value")))
        .thenAnswer((value) async => accessToken);

    apigeeAuthStorageImpl = ApigeeAuthStorageImpl(secureStorage);
  });

  group("Access and Refresh tokens are", () {
    test("retrieved from secure storage", () async {
      ApigeeAuthModel authModel = await apigeeAuthStorageImpl.getTokens();
      expect(authModel.accessToken, accessToken);
      expect(authModel.accessTokenExpiryInMsSinceEpoch, accessTokenExpiryInMs);
      expect(authModel.refreshToken, refreshToken);
      expect(
          authModel.refreshTokenExpiryInMsSinceEpoch, refreshTokenExpiryInMs);
    });

    test("not present in secure storage", () async {
      when(secureStorage.getItem(key: accessTokenKey))
          .thenAnswer((value) async => null);
      when(secureStorage.getItem(key: accessTokenExpiryInMsKey))
          .thenAnswer((value) async => null);

      when(secureStorage.getItem(key: refreshTokenKey))
          .thenAnswer((value) async => null);
      when(secureStorage.getItem(key: refreshTokenExpiryInMsKey))
          .thenAnswer((value) async => null);

      ApigeeAuthModel authModel = await apigeeAuthStorageImpl.getTokens();

      expect(authModel.accessToken, "");
      expect(DateUtils.dateOnly(authModel.accessTokenExpiry),
          DateUtils.dateOnly(DateTime.now().add(Duration(days: -365))));
      expect(authModel.refreshToken, "");
      expect(DateUtils.dateOnly(authModel.refreshTokenExpiry),
          DateUtils.dateOnly(DateTime.now().add(Duration(days: -365))));
    });
  });

  test("Access and Refresh tokens are set in secure storage", () async {
    GenerateAccessTokenResp apiResponse =
        GenerateAccessTokenResp.fromJson(jsonAPIResponse);
    ApigeeAuthModel apigeeAuthModel =
        ApigeeAuthModel.fromAPIResponse(apiResponse: apiResponse);

    await apigeeAuthStorageImpl.saveTokens(apigeeAuthModel: apigeeAuthModel);
    verify(secureStorage.setItem(
            key: accessTokenKey, value: apigeeAuthModel.accessToken))
        .called(1);
    verify(secureStorage.setItem(
            key: accessTokenExpiryInMsKey,
            value: apigeeAuthModel.accessTokenExpiryInMsSinceEpoch))
        .called(1);
    verify(secureStorage.setItem(
            key: refreshTokenKey, value: apigeeAuthModel.refreshToken))
        .called(1);
    verify(secureStorage.setItem(
        key: refreshTokenExpiryInMsKey,
        value: apigeeAuthModel.refreshTokenExpiryInMsSinceEpoch));
  });

  test("Access and Refresh tokens are cleared from secure storage", () async {
    await apigeeAuthStorageImpl.clearTokens();
    verify(secureStorage.deleteItem(key: accessTokenKey)).called(1);
    verify(secureStorage.deleteItem(key: accessTokenExpiryInMsKey)).called(1);
    verify(secureStorage.deleteItem(key: refreshTokenKey)).called(1);
    verify(secureStorage.deleteItem(key: refreshTokenExpiryInMsKey)).called(1);
  });
}
