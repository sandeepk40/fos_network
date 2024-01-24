import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";
import "cpv_details.dart";

part "cpv_report_resp.g.dart";

@JsonSerializable()
class CPVReportResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final List<CPVDetails> data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CPVReportResp({required this.status, required this.data, this.errorResponse});

  factory CPVReportResp.fromJson(Map<String, dynamic> json) {
    return _$CPVReportRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CPVReportRespToJson(this);
  }
}
