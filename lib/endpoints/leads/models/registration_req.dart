import "package:json_annotation/json_annotation.dart";

part "registration_req.g.dart";

@JsonSerializable()
class RegistrationReq {
  @JsonKey(name: "deviceId")
  late String deviceId;

  @JsonKey(name: "osVersion")
  late String osVersion;

  @JsonKey(name: "platform")
  late String platform;

  @JsonKey(name: "pushToken")
  late String pushToken;

  @JsonKey(name: "make")
  late String make;

  @JsonKey(name: "model")
  late String model;

  @JsonKey(name: "isApnsTestToken")
  late bool isApnsTestToken;

  @JsonKey(name: "override")
  late bool overridee;

  RegistrationReq(
      {required this.deviceId,
      required this.osVersion,
      required this.platform,
      required this.pushToken,
      required this.make,
      required this.model,
      required this.isApnsTestToken,
      required this.overridee});

  factory RegistrationReq.fromJson(Map<String, dynamic> json) =>
      _$RegistrationReqFromJson(json);

  Map<String, dynamic> toJson() => _$RegistrationReqToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RegistrationReq &&
          runtimeType == other.runtimeType &&
          deviceId == other.deviceId &&
          osVersion == other.osVersion &&
          platform == other.platform &&
          pushToken == other.pushToken &&
          make == other.make &&
          model == other.model &&
          isApnsTestToken == other.isApnsTestToken &&
          overridee == other.overridee;

  @override
  int get hashCode =>
      deviceId.hashCode ^
      osVersion.hashCode ^
      platform.hashCode ^
      pushToken.hashCode ^
      make.hashCode ^
      model.hashCode ^
      isApnsTestToken.hashCode ^
      overridee.hashCode;
}
