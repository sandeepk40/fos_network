import "package:json_annotation/json_annotation.dart";

part "apigee_access_token_resp.g.dart";

@JsonSerializable()
class ApigeeAccessTokenResp {
  @JsonKey(name: "refresh_token_expires_in")
  late int refreshTokenExpiry;

  @JsonKey(name: "id_token")
  late String idToken;

  @JsonKey(name: "token_type")
  late String tokenType;

  @JsonKey(name: "issued_at")
  late String issuedAt;

  @JsonKey(name: "access_token")
  late String accessToken;
  @JsonKey(name: "application_name")
  late String applicationName;
  @JsonKey(name: "scope")
  late String scope;
  @JsonKey(name: "expires_in")
  late double expiresIn;
  @JsonKey(name: "refresh_count")
  late String refreshCount;
  @JsonKey(name: "status")
  late String status;

  ApigeeAccessTokenResp(
      this.refreshTokenExpiry,
      this.idToken,
      this.tokenType,
      this.issuedAt,
      this.accessToken,
      this.applicationName,
      this.scope,
      this.expiresIn,
      this.refreshCount,
      this.status);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApigeeAccessTokenResp &&
          runtimeType == other.runtimeType &&
          refreshTokenExpiry == other.refreshTokenExpiry &&
          idToken == other.idToken &&
          tokenType == other.tokenType &&
          issuedAt == other.issuedAt &&
          accessToken == other.accessToken &&
          applicationName == other.applicationName &&
          scope == other.scope &&
          expiresIn == other.expiresIn &&
          refreshCount == other.refreshCount &&
          status == other.status;

  @override
  int get hashCode =>
      refreshTokenExpiry.hashCode ^
      idToken.hashCode ^
      tokenType.hashCode ^
      issuedAt.hashCode ^
      accessToken.hashCode ^
      applicationName.hashCode ^
      scope.hashCode ^
      expiresIn.hashCode ^
      refreshCount.hashCode ^
      status.hashCode;

  factory ApigeeAccessTokenResp.fromJson(Map<String, dynamic> json) =>
      _$ApigeeAccessTokenRespFromJson(json);

  Map<String, dynamic> toJson() => _$ApigeeAccessTokenRespToJson(this);
}
