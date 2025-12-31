import "package:json_annotation/json_annotation.dart";

part "vahan_report_data.g.dart";

@JsonSerializable()
class VahanReportData {
   @JsonKey(name: "docId")
  final String? docId;

  @JsonKey(name: "dmsId")
  final String? dmsId;

  @JsonKey(name: "gcpId")
  final String? gcpId;
  
  VahanReportData({
    required this.docId,
    required this.dmsId,
    required this.gcpId,
  });

 

  factory VahanReportData.fromJson(Map<String, dynamic> json) {
    return _$VahanReportDataFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$VahanReportDataToJson(this);
  }
}
