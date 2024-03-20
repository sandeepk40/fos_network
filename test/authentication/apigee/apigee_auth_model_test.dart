import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:network/authentication/apigee/apigee_auth_model.dart";
import "package:network/endpoints/login/models/apigee_access_token_resp.dart";
import "package:network/endpoints/login/models/generate_access_token_resp.dart";

void main() {
  group("Auth model is retrieved from Storage", () {
    test("has valid accessToken and refreshToken", () {
      final accessTokenExpiryInMs = DateTime.now()
          .add(Duration(minutes: 30))
          .millisecondsSinceEpoch
          .toString();
      final refreshTokenExpiryInMs = DateTime.now()
          .add(Duration(days: 1))
          .millisecondsSinceEpoch
          .toString();
      ApigeeAuthModel apigeeAuthModel = ApigeeAuthModel.fromSecureStorage(
          accessToken: "accessToken",
          accessTokenExpiryInMs: accessTokenExpiryInMs,
          refreshToken: "refreshToken",
          refreshTokenExpiryInMs: refreshTokenExpiryInMs);
      expect(apigeeAuthModel.isAccessTokenValid(expiryBuffer: 300), true);
      expect(apigeeAuthModel.isRefreshTokenValid, true);
      expect(apigeeAuthModel.accessTokenExpiryInMsSinceEpoch,
          accessTokenExpiryInMs);
      expect(apigeeAuthModel.refreshTokenExpiryInMsSinceEpoch,
          refreshTokenExpiryInMs);
    });

    test("has invalid accessToken but valid refreshToken", () {
      ApigeeAuthModel apigeeAuthModel = ApigeeAuthModel.fromSecureStorage(
          accessToken: "accessToken",
          accessTokenExpiryInMs: DateTime.now()
              .add(Duration(seconds: 200))
              .millisecondsSinceEpoch
              .toString(),
          refreshToken: "refreshToken",
          refreshTokenExpiryInMs: DateTime.now()
              .add(Duration(days: 1))
              .millisecondsSinceEpoch
              .toString());
      expect(apigeeAuthModel.isAccessTokenValid(expiryBuffer: 300), false);
      expect(apigeeAuthModel.isRefreshTokenValid, true);
    });

    test("has invalid accessToken and refreshToken", () {
      ApigeeAuthModel apigeeAuthModel = ApigeeAuthModel.fromSecureStorage(
          accessToken: "accessToken",
          accessTokenExpiryInMs:
              DateTime.now().millisecondsSinceEpoch.toString(),
          refreshToken: "refreshToken",
          refreshTokenExpiryInMs:
              DateTime.now().millisecondsSinceEpoch.toString());
      expect(apigeeAuthModel.isAccessTokenValid(expiryBuffer: 300), false);
      expect(apigeeAuthModel.isRefreshTokenValid, false);
    });
  });

  group("Auth model is retrieved from JSON", () {
    final jsonAPIResponse = {
      "refresh_token_expires_in": 86399,
      "refresh_token_status": "approved",
      "old_access_token_life_time": "",
      "sessionid": "586a1119-61d9-4f27-a9e8-064416c2ff107899",
      "token_type": "Bearer",
      "issued_at": "1692182250093",
      "access_token": "jktP1zKI8yTAcWXlUuKt3AadHfhT",
      "refresh_token": "PGGEyAr7o8FNmywGykCteoZG9pdom0ay",
      "application_name": "ee915961-9ed6-4ec3-898e-af4351b38fa4",
      "scope": "openid email profile",
      "refresh_token_issued_at": "1692182250093",
      "expires_in": 1799,
      "refresh_count": "0",
      "status": "approved",
      "id_token":
          "eyJhbGciOiJSUzI1NiIsImtpZCI6InB1YmxpYzoyM2QxODcwZC1iNDA4LTQyMTAtYmI4Mi1kMmNmNWE1NWQ3YmQiLCJ0eXAiOiJKV1QifQ.eyJVUE4iOiIxMDAwMDUwMTAiLCJhdF9oYXNoIjoiWGliMDBBREJjZWxMc1podF9ZRTlmdyIsImF1ZCI6WyJGT1MiXSwiYXV0aF90aW1lIjoxNjkyMTgyMjI4LCJiaXJ0aGRhdGUiOiIxOTkxLTAxLTI1IiwiZW1haWwiOiJTLkpBWUFC"
    };
    test("is a valid object", () {
      ApigeeAuthModel apigeeAuthModel = ApigeeAuthModel.fromAPIResponse(
          apiResponse: GenerateAccessTokenResp.fromJson(jsonAPIResponse));

      expect(apigeeAuthModel, isInstanceOf<ApigeeAuthModel>());
    });
  });

  group("Auth model is retrieved from JSON for Apigee dev API", () {
    final jsonAPIResponse = {
      "refresh_token_expires_in": 0,
      "id_token":
          "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxMDAwMDUyOTgiLCJhdWQiOiJhdWRpZW5jZTEiLCJpc3MiOiJ1cm46Ly9hcGlnZWUtZWRnZS1KV1QtcG9saWN5LXRlc3QiLCJleHAiOjE3MTA5NTIzOTgsImlhdCI6MTcxMDkyMzU5OCwianRpIjoiMmY0OTQ4YWQtMTI1MS00MTM4LTk3NmMtZTY1YTI4MDZkNWM5Iiwic2lkIjoiOWI0N2I1ODQzZTUxMTgzZDVhMjU0ZjBjOTc3OWFlYTUifQ.rvuQkIaCqDXuqGNurNcumWROjbUfWGhfORPri_smlDs",
      "token_type": "Bearer",
      "issued_at": "1710923598830",
      "access_token": "p7FTyE2ompDVvNpTQJ5VlOOVvLcS",
      "application_name": "58df4511-7e2a-4fb5-b9cf-ee2e91420b7c",
      "scope": "",
      "expires_in": 1799,
      "refresh_count": "0",
      "status": "approved"
    };

    test("is a valid object", () {
      ApigeeAuthModel apigeeAuthModel = ApigeeAuthModel.fromApigeeAPIResponse(
          apiResponse: ApigeeAccessTokenResp.fromJson(jsonAPIResponse));

      expect(apigeeAuthModel, isInstanceOf<ApigeeAuthModel>());
    });
  });

  test("Apigee auth model finds no token in storage", () {
    ApigeeAuthModel apigeeAuthModel = ApigeeAuthModel.noTokenInSecureStorage();

    expect(apigeeAuthModel.isAccessTokenValid(expiryBuffer: 300), false);
    expect(apigeeAuthModel.isRefreshTokenValid, false);
    expect(apigeeAuthModel.accessToken, "");
    expect(DateUtils.dateOnly(apigeeAuthModel.accessTokenExpiry),
        DateUtils.dateOnly(DateTime.now().add(Duration(days: -365))));
    expect(apigeeAuthModel.refreshToken, "");
    expect(DateUtils.dateOnly(apigeeAuthModel.refreshTokenExpiry),
        DateUtils.dateOnly(DateTime.now().add(Duration(days: -365))));
  });
}
