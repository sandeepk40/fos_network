import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "aml_report_resp.g.dart";

@JsonSerializable()
class AMLReportResp {
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "data")
  final AMLReportData data;
  @JsonKey(name: "errorCode")
  final String? errorCode;
  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  AMLReportResp(this.status, this.data, {this.errorCode, this.errorResponse});

  factory AMLReportResp.fromJson(Map<String, dynamic> json) {
    return _$AMLReportRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$AMLReportRespToJson(this);
  }
}

@JsonSerializable()
class AMLReportData {
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "match")
  final bool match;

  AMLReportData({required this.name, required this.match});

  factory AMLReportData.fromJson(Map<String, dynamic> json) {
    return _$AMLReportDataFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$AMLReportDataToJson(this);
  }
}
