import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "lead_search_response.g.dart";
@JsonSerializable()
class LeadSearchResponse {
  @JsonKey(name: "status")
  late String status;
  @JsonKey(name: "data")
  final List<LeadSearchDetails> data;
  @JsonKey(name: "errorCode")
  late String? errorCode;
  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;
  LeadSearchResponse(
      {required this.status,
      required this.data,
      this.errorCode = "",
      this.errorResponse});
  factory LeadSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$LeadSearchResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LeadSearchResponseToJson(this);
}
@JsonSerializable()
class LeadSearchDetails {
  @JsonKey(name: "leadId")
  final String? leadId;
  @JsonKey(name: "firstName")
  final String? firstName;
  @JsonKey(name: "middleName")
  final String? middleName;
  @JsonKey(name: "lastName")
  final String? lastName;
  @JsonKey(name: "mobileNumber")
  final String? mobileNumber;
  @JsonKey(name: "constitution")
  final String? constitution;
  @JsonKey(name: "emailId")
  final String? emailId;
  @JsonKey(name: "userId")
  final String? userId;
  @JsonKey(name: "applicantId")
  final String? applicantId;
  @JsonKey(name: "vertical")
  final String? vertical;
  @JsonKey(name: "branch")
  final String? branch;
  @JsonKey(name: "leadStatus")
  final String? leadStatus;
  @JsonKey(name: "dealerCode")
  final String? dealerCode;
  @JsonKey(name: "assetCode")
  final String? assetCode;
  @JsonKey(name: "requestedLoanAmount")
  final int? requestedLoanAmount;
  @JsonKey(name: "applicationId")
  final String? applicationId;
  @JsonKey(name: "applicationStatus")
  final String? applicationStatus;
  @JsonKey(name: "applicationCreatedOn")
  final int? applicationCreatedOn;
  @JsonKey(name: "fiIndicator")
  final bool? fiIndicator;
  @JsonKey(name: "customerId")
  final String? customerId;
  @JsonKey(name: "leadSource")
  final String? leadSource;
  @JsonKey(name: "createdAt")
  final int? createdAt;
  @JsonKey(name: "updatedAt")
  final int? updatedAt;
  @JsonKey(name: "coApplicants")
  final List<CoApplicants> coApplicants;
  @JsonKey(name: "guarantors")
  final List<CoApplicants> guarantors;
  @JsonKey(name: "contractType")
  final String? contractType;
  @JsonKey(name: "existingContractNo")
  final String? existingContractNo;
  @JsonKey(name: "contractCode")
  final String? contractCode;
  @JsonKey(name: "assigned")
  final bool? assigned;
  @JsonKey(name: "applicationState")
  String? applicationState;
  @JsonKey(name: "pan")
  String? pan;
  
  LeadSearchDetails(
      {required this.leadId,
      required this.mobileNumber,
      required this.branch,
      this.firstName = "",
      this.lastName = "",
      this.middleName = "",
      required this.constitution,
      required this.emailId,
      required this.userId,
      required this.vertical,
      required this.leadStatus,
      required this.dealerCode,
      required this.assetCode,
      required this.requestedLoanAmount,
      required this.applicationStatus,
      required this.applicationCreatedOn,
      required this.fiIndicator,
      this.customerId,
      this.leadSource,
      required this.createdAt,
      required this.updatedAt,
      this.coApplicants = const [],
      required this.applicantId,
      this.applicationId = "",
      this.contractType="",
      this.guarantors = const [],
      this.existingContractNo,
      this.contractCode,
      this.assigned,
      this.applicationState,
      this.pan});
  factory LeadSearchDetails.fromJson(Map<String, dynamic> json) =>
      _$LeadSearchDetailsFromJson(json);
  Map<String, dynamic> toJson() => _$LeadSearchDetailsToJson(this);
}
@JsonSerializable()
class CoApplicants {
  @JsonKey(name: "mobileNumber")
  final String mobileNumber;
  @JsonKey(name: "firstName")
  final String firstName;
  @JsonKey(name: "lastName")
  final String lastName;
  @JsonKey(name: "middleName")
  late String middleName;
  @JsonKey(name: "applicantId")
  final String applicantId;
  CoApplicants({
    required this.mobileNumber,
    required this.firstName,
    required this.lastName,
    required this.applicantId,
    this.middleName = "",
  });
  factory CoApplicants.fromJson(Map<String, dynamic> json) =>
      _$CoApplicantsFromJson(json);
  Map<String, dynamic> toJson() => _$CoApplicantsToJson(this);
}
@JsonSerializable()
class Guarantors {
  @JsonKey(name: "mobileNumber")
  final String mobileNumber;
  @JsonKey(name: "firstName")
  final String firstName;
  @JsonKey(name: "lastName")
  final String lastName;
  @JsonKey(name: "middleName")
  late String middleName;
  @JsonKey(name: "applicantId")
  final String applicantId;
  Guarantors(
      {required this.mobileNumber,
      required this.firstName,
      required this.lastName,
      required this.applicantId,
      this.middleName = ""});
  factory Guarantors.fromJson(Map<String, dynamic> json) =>
      _$GuarantorsFromJson(json);
  Map<String, dynamic> toJson() => _$GuarantorsToJson(this);
}