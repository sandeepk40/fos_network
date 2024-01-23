import "package:json_annotation/json_annotation.dart";

part "cpv_report_resp.g.dart";

@JsonSerializable()
class CPVReportResp {
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "data")
  final String data;

  CPVReportResp(this.status, this.data);

  factory CPVReportResp.fromJson(Map<String, dynamic> json) {
    return _$CPVReportRespFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CPVReportRespToJson(this);
  }
}
