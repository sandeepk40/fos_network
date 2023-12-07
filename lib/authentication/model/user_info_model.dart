import "package:json_annotation/json_annotation.dart";

part "user_info_model.g.dart";

@JsonSerializable()
class UserInfoModel {
  @JsonKey(name: "name")
  String? name;

  @JsonKey(name: "email")
  String? email;

  @JsonKey(name: "sub")
  String? sub;

  @JsonKey(name: "at_hash")
  String? atHash;

  @JsonKey(name: "iss")
  String? iss;

  @JsonKey(name: "jti")
  String? jti;

  @JsonKey(name: "nonce")
  String? nonce;

  @JsonKey(name: "preferred_username")
  String? preferredUsername;

  @JsonKey(name: "sid")
  String? sId;

  @JsonKey(name: "unique_name")
  String? uniqueName;

  @JsonKey(name: "UPN")
  String? upn;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserInfoModel &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          email == other.email &&
          sub == other.sub &&
          atHash == other.atHash &&
          iss == other.iss &&
          jti == other.jti &&
          nonce == other.nonce &&
          preferredUsername == other.preferredUsername &&
          sId == other.sId &&
          uniqueName == other.uniqueName &&
          upn == other.upn;

  @override
  int get hashCode =>
      name.hashCode ^
      email.hashCode ^
      sub.hashCode ^
      atHash.hashCode ^
      iss.hashCode ^
      jti.hashCode ^
      nonce.hashCode ^
      preferredUsername.hashCode ^
      sId.hashCode ^
      uniqueName.hashCode ^
      upn.hashCode;
  UserInfoModel(
      {this.name,
      this.email,
      this.sub,
      this.atHash,
      this.iss,
      this.jti,
      this.nonce,
      this.preferredUsername,
      this.sId,
      this.uniqueName,
      this.upn});

  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoModelToJson(this);
}
