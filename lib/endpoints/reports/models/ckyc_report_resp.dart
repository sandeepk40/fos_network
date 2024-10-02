import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "ckyc_report_resp.g.dart";

@JsonSerializable()
class CKYCReportsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late CKYCReportData reports;

  CKYCReportsResp({required this.status, this.errorResponse, required this.reports});

  factory CKYCReportsResp.fromJson(Map<String, dynamic> json) =>
      _$CKYCReportsRespFromJson(json);

  Map<String, dynamic> toJson() => _$CKYCReportsRespToJson(this);
}

@JsonSerializable()
class CKYCReportData {
  @JsonKey(name: "req_status")
   String? reqStatus;

  @JsonKey(name: "kyc_status")
   String? kycStatus;

  @JsonKey(name: "kyc_mode")
   String? kycMode;

  @JsonKey(name: "kyc_remarks")
   String? kycRemarks;

  @JsonKey(name: "mobile_number")
  String? mobileNumber;

  @JsonKey(name: "application_id")
  String? applicationId;

  @JsonKey(name: "pan")
  String? pan;

  @JsonKey(name: "entity_type")
  String? entityType;

  @JsonKey(name: "ckyc_id_type")
  String? ckycIdType;

  @JsonKey(name: "ckyc_number")
  String? ckycNumber;

  @JsonKey(name: "kyc_data")
  List<KycData> kycData;

  CKYCReportData({required this.reqStatus,
    required this.kycStatus,
    required this.kycMode,
    required this.kycRemarks,
    required this.mobileNumber,
    required this.applicationId,
    required this.ckycNumber,
    required this.ckycIdType,
    required this.entityType,
    required this.pan,
    required this.kycData

  });

  factory CKYCReportData.fromJson(Map<String, dynamic> json) =>
      _$CKYCReportDataFromJson(json);

  Map<String, dynamic> toJson() => _$CKYCReportDataToJson(this);
}

@JsonSerializable()
class KycData {
  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "report_url")
  String? reportUrl;

   @JsonKey(name: "report_details")
  List<ReportDetails> reportDetails;




  KycData({required this.title,
    required this.reportUrl,
    required this.reportDetails
  });

  factory KycData.fromJson(Map<String, dynamic> json) =>
      _$KycDataFromJson(json);

  Map<String, dynamic> toJson() => _$KycDataToJson(this);

}

@JsonSerializable()
class ReportDetails {
  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "value")
  String? value;


  ReportDetails({required this.title,
    required this.value,
  });

  factory ReportDetails.fromJson(Map<String, dynamic> json) =>
      _$ReportDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ReportDetailsToJson(this);

}
