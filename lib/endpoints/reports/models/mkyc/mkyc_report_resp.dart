import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";
import "mkyc_details.dart";

part "mkyc_report_resp.g.dart";

@JsonSerializable()
class MKYCReportResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final List<MKYCDetails>? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  MKYCReportResp({required this.status, this.data, this.errorResponse});

  factory MKYCReportResp.fromJson(Map<String, dynamic> json) {
    return _$MKYCReportRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$MKYCReportRespToJson(this);
  }
}
