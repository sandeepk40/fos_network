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

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserInfoModel &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          email == other.email &&
          sub == other.sub;

  @override
  int get hashCode => name.hashCode ^ email.hashCode ^ sub.hashCode;
  UserInfoModel({
    this.name,
    this.email,
    this.sub,
  });

  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoModelToJson(this);
}
