import "package:json_annotation/json_annotation.dart";

part "generate_access_token_resp.g.dart";

@JsonSerializable()
class GenerateAccessTokenResp {
  @JsonKey(name: "refresh_token_expires_in")
  late int refreshTokenExpiry;

  @JsonKey(name: "refresh_token")
  late String refreshToken;

  @JsonKey(name: "refresh_token_issued_at")
  late String refreshTokenIssuedAt;

  @JsonKey(name: "expires_in")
  late int accessTokenExpiry;

  @JsonKey(name: "access_token")
  late String accessToken;

  @JsonKey(name: "issued_at")
  late String accessTokenIssuedAt;

  @JsonKey(name: "id_token")
  late String idToken;

  GenerateAccessTokenResp(this.refreshTokenExpiry, this.refreshToken,
      this.accessTokenExpiry, this.accessToken, this.idToken);

  factory GenerateAccessTokenResp.fromJson(Map<String, dynamic> json) =>
      _$GenerateAccessTokenRespFromJson(json);

  Map<String, dynamic> toJson() => _$GenerateAccessTokenRespToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GenerateAccessTokenResp &&
          runtimeType == other.runtimeType &&
          refreshTokenExpiry == other.refreshTokenExpiry &&
          refreshToken == other.refreshToken &&
          refreshTokenIssuedAt == other.refreshTokenIssuedAt &&
          accessTokenExpiry == other.accessTokenExpiry &&
          accessToken == other.accessToken &&
          accessTokenIssuedAt == other.accessTokenIssuedAt &&
          idToken == other.idToken;

  @override
  int get hashCode =>
      refreshTokenExpiry.hashCode ^
      refreshToken.hashCode ^
      refreshTokenIssuedAt.hashCode ^
      accessTokenExpiry.hashCode ^
      accessToken.hashCode ^
      accessTokenIssuedAt.hashCode ^
      idToken.hashCode;
}
