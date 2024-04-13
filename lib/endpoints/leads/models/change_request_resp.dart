import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";
import "lead_resp.dart";

part "change_request_resp.g.dart";

@JsonSerializable()
class ChangeRequestResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final OfferData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ChangeRequestResp({
    this.data,
    required this.status,
    this.errorResponse,
  });

  factory ChangeRequestResp.fromJson(Map<String, dynamic> json) =>
      _$ChangeRequestRespFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeRequestRespToJson(this);
}
