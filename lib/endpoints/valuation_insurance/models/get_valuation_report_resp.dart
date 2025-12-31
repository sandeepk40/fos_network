import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";
part "get_valuation_report_resp.g.dart";

@JsonSerializable()
class GetValuationReportResp {
  @JsonKey(name: "status")
  late String status;
  @JsonKey(name: "data")
  ExternalValuationRespData data;
  @JsonKey(name: "errorCode")
  late String errorCode;
  @JsonKey(name: "errorMessages")
  late ErrorResponse? errorResponse;

  GetValuationReportResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory GetValuationReportResp.fromJson(Map<String, dynamic> json) =>
      _$GetValuationReportRespFromJson(json);

  Map<String, dynamic> toJson() => _$GetValuationReportRespToJson(this);
}

@JsonSerializable()
class ExternalValuationRespData {
  @JsonKey(name: "valuationAmount")
  late String? valuationAmount;
  @JsonKey(name: "reportPdfUrl")
  late String? reportPdfUrl;
  @JsonKey(name: "valuationDate")
  late String? valuationDate;
  @JsonKey(name: "message")
  late String? message;

  ExternalValuationRespData(
      {this.valuationAmount,
      this.reportPdfUrl,
      this.valuationDate,
      this.message});

  factory ExternalValuationRespData.fromJson(Map<String, dynamic> json) =>
      _$ExternalValuationRespDataFromJson(json);

  Map<String, dynamic> toJson() => _$ExternalValuationRespDataToJson(this);
}
