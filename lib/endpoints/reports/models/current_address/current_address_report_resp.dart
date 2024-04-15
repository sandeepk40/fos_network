import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";
import "current_address_proof_data.dart";
import "current_address_proof_details.dart";

part "current_address_report_resp.g.dart";

@JsonSerializable()
class CurrentAddressProofReportResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final CurrentAddressProofData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CurrentAddressProofReportResp({
    required this.status,
    this.data,
    this.errorResponse,
  });

  factory CurrentAddressProofReportResp.fromJson(Map<String, dynamic> json) {
    return _$CurrentAddressProofReportRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CurrentAddressProofReportRespToJson(this);
  }
}
