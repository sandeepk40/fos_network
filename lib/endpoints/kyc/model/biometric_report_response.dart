import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";
part "biometric_report_response.g.dart";

@JsonSerializable()
class BiometricResponse {
  @JsonKey(name: "status")
  late String status;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;
  @JsonKey(name: "data")
  BiometricReportData? biometricReportData;
  BiometricResponse({
    required this.status,
    required this.biometricReportData,
  });
  factory BiometricResponse.fromJson(Map<String, dynamic> json) =>
      _$BiometricResponseFromJson(json);
  Map<String, dynamic> toJson() => _$BiometricResponseToJson(this);
}

@JsonSerializable()
class BiometricReportData {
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
  @JsonKey(name: "customerId")
  String? customerId;
  @JsonKey(name: "entity_type")
  String? entityType;
  @JsonKey(name: "kyc_data")
  List<BiometricKycData> biomertricKycData;
  BiometricReportData({
    required this.reqStatus,
    required this.kycStatus,
    required this.kycMode,
    required this.kycRemarks,
    required this.mobileNumber,
    required this.applicationId,
    required this.customerId,
    required this.entityType,
    required this.biomertricKycData,
  });
  factory BiometricReportData.fromJson(Map<String, dynamic> json) =>
      _$BiometricReportDataFromJson(json);
  Map<String, dynamic> toJson() => _$BiometricReportDataToJson(this);
}

@JsonSerializable()
class BiometricKycData {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "report_url")
  String? reportUrl;
  @JsonKey(name: "report_details")
  List<BioReportDetail>? reportDetails;
  BiometricKycData({
    required this.title,
    required this.reportUrl,
    required this.reportDetails,
  });
  factory BiometricKycData.fromJson(Map<String, dynamic> json) =>
      _$BiometricKycDataFromJson(json);
  Map<String, dynamic> toJson() => _$BiometricKycDataToJson(this);
}

@JsonSerializable()
class BioReportDetail {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "value")
  String? value;
  BioReportDetail({
    required this.title,
    required this.value,
  });
  factory BioReportDetail.fromJson(Map<String, dynamic> json) =>
      _$BioReportDetailFromJson(json);
  Map<String, dynamic> toJson() => _$BioReportDetailToJson(this);
}
