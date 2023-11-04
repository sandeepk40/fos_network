import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "sanction_details_resp.g.dart";

@JsonSerializable()
class SanctionDetailsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  String? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SanctionDetailsResp({required this.status, this.data, this.errorResponse});

  factory SanctionDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$SanctionDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$SanctionDetailsRespToJson(this);
}
