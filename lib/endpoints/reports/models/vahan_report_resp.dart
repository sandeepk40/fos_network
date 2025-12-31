import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "vahan_report_data.dart";

part "vahan_report_resp.g.dart";

@JsonSerializable()
class VahanReportResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  VahanReportData? data;

  VahanReportResponse({required this.status, this.data, this.errorResponse});

  factory VahanReportResponse.fromJson(Map<String, dynamic> json) =>
      _$VahanReportResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VahanReportResponseToJson(this);
}


