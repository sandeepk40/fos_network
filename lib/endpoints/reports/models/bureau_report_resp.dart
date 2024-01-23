import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "bureau_report_resp.g.dart";

@JsonSerializable()
class BureauReportResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  DataResponse? data;

  BureauReportResponse({required this.status, this.data, this.errorResponse});

  factory BureauReportResponse.fromJson(Map<String, dynamic> json) =>
      _$BureauReportResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BureauReportResponseToJson(this);
}

@JsonSerializable()
class DataResponse {
  @JsonKey(name: "document")
  final String document;

  DataResponse({required this.document});

  factory DataResponse.fromJson(Map<String, dynamic> json) =>
      _$DataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DataResponseToJson(this);
}
