import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "applications_resp.g.dart";

@JsonSerializable()
class ApplicationsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final List<ApplicationsDetails> lead;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ApplicationsResp(
      {required this.status,
      required this.lead,
      this.errorCode = "",
      this.errorResponse});

  factory ApplicationsResp.fromJson(Map<String, dynamic> json) =>
      _$ApplicationsRespFromJson(json);
  Map<String, dynamic> toJson() => _$ApplicationsRespToJson(this);
}

@JsonSerializable()
class ApplicationsDetails {
  @JsonKey(name: "leadId")
  final String leadId;

  @JsonKey(name: "firstName")
  final String? firstName;

  @JsonKey(name: "middleName")
  final String? middleName;

  @JsonKey(name: "lastName")
  final String? lastName;

  @JsonKey(name: "mobileNumber")
  final String mobileNumber;

  @JsonKey(name: "constitution")
  final String constitution;

  @JsonKey(name: "emailId")
  final String? email;

  @JsonKey(name: "userId")
  final String userid;

  @JsonKey(name: "applicantId")
  final String? applicantId;

  @JsonKey(name: "leadStatus")
  final String leadStatus;

  @JsonKey(name: "dealerCode")
  final String dealerCode;

  @JsonKey(name: "assetCode")
  final String assetCode;

  @JsonKey(name: "requestedLoanAmount")
  final int requestedLoanAmount;

  @JsonKey(name: "applicationId")
  final String? applicationId;

  @JsonKey(name: "applicationStatus")
  final String? applicationStatus;

  @JsonKey(name: "applicationCreatedOn")
  final int? applicationCreatedOn;

  @JsonKey(name: "createdAt")
  final int createdAt;

  @JsonKey(name: "updatedAt")
  final int updatedAt;

  @JsonKey(name: "contractType")
  final String? contractType;

  @JsonKey(name: "vertical")
  final String? vertical;

  @JsonKey(name: "fiIndicator")
  final bool? fiIndicator;

  ApplicationsDetails({
    required this.leadId,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.mobileNumber,
    required this.constitution,
    required this.email,
    required this.userid,
    required this.applicantId,
    required this.leadStatus,
    required this.dealerCode,
    required this.assetCode,
    required this.requestedLoanAmount,
    this.applicationId,
    this.applicationStatus,
    this.applicationCreatedOn,
    required this.createdAt,
    required this.updatedAt,
    required this.contractType,
    required this.vertical,
    this.fiIndicator,
  });

  factory ApplicationsDetails.fromJson(Map<String, dynamic> json) =>
      _$ApplicationsDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$ApplicationsDetailsToJson(this);
}
