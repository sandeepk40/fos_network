import "package:json_annotation/json_annotation.dart";

part "reports_resp.g.dart";

@JsonSerializable()
class ReportsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late List<ReportData> reports;

  ReportsResp({required this.status, required this.reports});

  factory ReportsResp.fromJson(Map<String, dynamic> json) =>
      _$ReportsRespFromJson(json);

  Map<String, dynamic> toJson() => _$ReportsRespToJson(this);
}

@JsonSerializable()
class ReportData {
  @JsonKey(name: "title")
  late String title;

  @JsonKey(name: "reportType")
  late String reportType;

  @JsonKey(name: "availableStatus")
  late bool availableStatus;

  @JsonKey(name: "contentType")
  late String contentType;

  @JsonKey(name: "url")
  String url;

  ReportData(
      {required this.title,
      required this.reportType,
      required this.availableStatus,
      required this.contentType,
      required this.url});

  factory ReportData.fromJson(Map<String, dynamic> json) =>
      _$ReportDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReportDataToJson(this);
}
