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

  @JsonKey(name: "mobileNo")
  String? mobileNo;

  UserInfoModel({
    this.name,
    this.email,
    this.sub,
    this.mobileNo,
  });

  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoModelToJson(this);
}
