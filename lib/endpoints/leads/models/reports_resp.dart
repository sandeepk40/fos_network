import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "no_offer_data.dart";

part "reports_resp.g.dart";

@JsonSerializable()
class ReportsResp {
  @JsonKey(name: "reports")
  late List<ReportData> reports;

  ReportsResp(
      {required this.reports});

  factory ReportsResp.fromJson(Map<String, dynamic> json) =>
      _$ReportsRespFromJson(json);

  Map<String, dynamic> toJson() => _$ReportsRespToJson(this);
}

@JsonSerializable()
class ReportData {
  @JsonKey(name: "report")
  late String report;

  @JsonKey(name: "available")
  late bool available;

  @JsonKey(name: "type")
  late String type;

  @JsonKey(name: "url")
  String url;

  ReportData(
      {required this.report,
        required this.available,
        required this.type,
        required this.url});

  factory ReportData.fromJson(Map<String, dynamic> json) =>
      _$ReportDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReportDataToJson(this);
}

