import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "read_notification_resp.g.dart";

@JsonSerializable()
class ReadNotificationResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final Data? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ReadNotificationResp({
    required this.status,
    this.data,
    this.errorResponse,
  });

  factory ReadNotificationResp.fromJson(Map<String, dynamic> json) =>
      _$ReadNotificationRespFromJson(json);

  Map<String, dynamic> toJson() => _$ReadNotificationRespToJson(this);
}

@JsonSerializable()
class Data {
  Data();

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
