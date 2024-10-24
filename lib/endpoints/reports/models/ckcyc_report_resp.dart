// import "package:json_annotation/json_annotation.dart";
//
// part "ckyc_report_resp.g.dart";
//
// @JsonSerializable()
// class CKYCReportsResp {
//   @JsonKey(name: "status")
//   late String status;
//
//   @JsonKey(name: "data")
//   late List<CKYCReportData> reports;
//
//   CKYCReportsResp({required this.status, required this.reports});
//
//   factory CKYCReportsResp.fromJson(Map<String, dynamic> json) =>
//       _$CKYCReportsRespFromJson(json);
//
//   Map<String, dynamic> toJson() => _$CKYCReportsRespToJson(this);
// }
//
// @JsonSerializable()
// class CKYCReportData {
//   @JsonKey(name: "title")
//   late String title;
//
//   @JsonKey(name: "reportType")
//   late String reportType;
//
//   @JsonKey(name: "availableStatus")
//   late bool availableStatus;
//
//   @JsonKey(name: "contentType")
//   late String contentType;
//
//   @JsonKey(name: "url")
//   String url;
//
//   CKYCReportData(
//       {required this.title,
//         required this.reportType,
//         required this.availableStatus,
//         required this.contentType,
//         required this.url});
//
//   factory CKYCReportData.fromJson(Map<String, dynamic> json) =>
//       _$CKYCReportDataFromJson(json);
//
//   Map<String, dynamic> toJson() => _$CKYCReportDataToJson(this);
// }
