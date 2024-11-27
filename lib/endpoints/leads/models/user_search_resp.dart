import "dart:convert";

import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "user_search_resp.g.dart";

UserSearchResp userSearchRespFromJson(String str) =>
    UserSearchResp.fromJson(json.decode(str));
String userSearchRespToJson(UserSearchResp data) => json.encode(data.toJson());

@JsonSerializable()
class UserSearchResp {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "data")
  Data? data;
  @JsonKey(name: "errorCode")
  late String? errorCode;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;
  UserSearchResp({
    this.status,
    this.data,
    this.errorCode,
    this.errorResponse,
  });
  factory UserSearchResp.fromJson(Map<String, dynamic> json) =>
      _$UserSearchRespFromJson(json);
  Map<String, dynamic> toJson() => _$UserSearchRespToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "sapCode")
  String? sapCode;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "mobileNo")
  String? mobileNo;
  @JsonKey(name: "verticalCode")
  String? verticalCode;
  Data({
    this.sapCode,
    this.name,
    this.mobileNo,
    this.verticalCode,
  });
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Data &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          sapCode == other.sapCode &&
          mobileNo == other.mobileNo &&
          verticalCode == other.verticalCode;
  @override
  int get hashCode =>
      name.hashCode ^
      sapCode.hashCode ^
      mobileNo.hashCode ^
      verticalCode.hashCode;
  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
  Map<String, dynamic> toJson() => _$DataToJson(this);
}
