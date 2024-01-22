
import "package:json_annotation/json_annotation.dart";

part "aml_report_resp.g.dart";

@JsonSerializable()
class AMLReportResp {
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "data")
  final AMLReportData data;

  AMLReportResp(this.status, this.data);

  factory AMLReportResp.fromJson(Map<String, dynamic> json){
    return _$AMLReportRespFromJson(json);
  }

  Map<String, dynamic> toJson(AMLReportResp amlReportResp) {
    return _$AMLReportRespToJson(amlReportResp);
  }

}

@JsonSerializable()
class AMLReportData {
  @JsonKey(name: "name")
  final String name;
  @JsonKey(name: "match")
  final bool match;

  AMLReportData({required this.name, required this.match});

  factory AMLReportData.fromJson(Map<String, dynamic> json){
    return _$AMLReportDataFromJson(json);
  }

  Map<String, dynamic> toJson(AMLReportData amlReportData) {
    return _$AMLReportDataToJson(amlReportData);
  }
}
