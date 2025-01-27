import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "fcu_status_report_resp.g.dart";

@JsonSerializable()
class FcuStatusReportResp {
  @JsonKey(name: "req_status")
  late String status;

  @JsonKey(name: "report_data")
  List<FCUStatusReportData> reportsData;

  FcuStatusReportResp({required this.status, required this.reportsData});

  factory FcuStatusReportResp.fromJson(Map<String, dynamic> json) =>
      _$FcuStatusReportRespFromJson(json);

  Map<String, dynamic> toJson() => _$FcuStatusReportRespToJson(this);
}

@JsonSerializable()
class FCUStatusReportData {
  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "report_url")
  String? reportUrl;

  @JsonKey(name: "report_details")
  List<ReportDetails> reportDetails;

  FCUStatusReportData(
      {required this.title,
        required this.reportUrl,
        required this.reportDetails,
       });

  factory FCUStatusReportData.fromJson(Map<String, dynamic> json) =>
      _$FCUStatusReportDataFromJson(json);

  Map<String, dynamic> toJson() => _$FCUStatusReportDataToJson(this);
}

@JsonSerializable()
class ReportDetails {
  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "value")
  String? value;

  ReportDetails({required this.title, this.value});

  factory ReportDetails.fromJson(Map<String, dynamic> json) =>
      _$ReportDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ReportDetailsToJson(this);
}

