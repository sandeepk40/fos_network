import "package:get/utils.dart";

import "../../endpoints/login/models/generate_access_token_resp.dart";

class ApigeeAuthModel {
  late String accessToken;
  late DateTime accessTokenExpiry;

  late String refreshToken;
  late DateTime refreshTokenExpiry;

  ApigeeAuthModel.fromSecureStorage(
      {required String accessToken,
      required String accessTokenExpiryInMs,
      required String refreshToken,
      required String refreshTokenExpiryInMs}) {
    this.accessToken = accessToken;
    accessTokenExpiry =
        DateTime.fromMillisecondsSinceEpoch(int.parse(accessTokenExpiryInMs));
    ;
    this.refreshToken = refreshToken;
    refreshTokenExpiry =
        DateTime.fromMillisecondsSinceEpoch(int.parse(refreshTokenExpiryInMs));
    ;
  }

  ApigeeAuthModel.fromAPIResponse(
      {required GenerateAccessTokenResp apiResponse}) {
    accessToken = apiResponse.accessToken;
    accessTokenExpiry = DateTime.fromMillisecondsSinceEpoch(
            int.parse(apiResponse.accessTokenIssuedAt))
        .add(Duration(seconds: apiResponse.accessTokenExpiry));

    refreshToken = apiResponse.refreshToken;
    refreshTokenExpiry = DateTime.fromMillisecondsSinceEpoch(
            int.parse(apiResponse.refreshTokenIssuedAt))
        .add(Duration(seconds: apiResponse.refreshTokenExpiry));
  }

  ApigeeAuthModel.noTokenInSecureStorage() {
    accessToken = "";
    accessTokenExpiry = DateTime.now().add(Duration(days: -365));

    refreshToken = "";
    refreshTokenExpiry = DateTime.now().add(Duration(days: -365));
  }

  bool isAccessTokenValid({required int expiryBuffer}) {
    int tokenExpiryTimeStamp = accessTokenExpiry.millisecondsSinceEpoch ~/
        Duration.millisecondsPerSecond;
    int nowTimeStamp =
        DateTime.now().millisecondsSinceEpoch ~/ Duration.millisecondsPerSecond;
    int diff = tokenExpiryTimeStamp - nowTimeStamp;
    return diff > expiryBuffer;
  }

  bool get isRefreshTokenValid {
    return (DateTime.now().compareTo(refreshTokenExpiry) < 0);
  }

  String get accessTokenExpiryInMsSinceEpoch {
    return accessTokenExpiry.millisecondsSinceEpoch.toString();
  }

  String get refreshTokenExpiryInMsSinceEpoch {
    return refreshTokenExpiry.millisecondsSinceEpoch.toString();
  }
}
