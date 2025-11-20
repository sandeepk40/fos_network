import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "applications_resp.g.dart";

@JsonSerializable()
class ApplicationsResp {
  @JsonKey(name: "status")
  late String? status;

  @JsonKey(name: "data")
  final List<ApplicationsDetails>? lead;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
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
  String? leadId;

  @JsonKey(name: "firstName")
  String? firstName;

  @JsonKey(name: "middleName")
  String? middleName;

  @JsonKey(name: "lastName")
  String? lastName;

  @JsonKey(name: "mobileNumber")
  String? mobileNumber;

  @JsonKey(name: "constitution")
  String? constitution;

  @JsonKey(name: "emailId")
  String? email;

  @JsonKey(name: "userId")
  String? userid;

  @JsonKey(name: "applicantId")
  String? applicantId;

  @JsonKey(name: "leadStatus")
  String? leadStatus;

  @JsonKey(name: "dealerCode")
  String? dealerCode;

  @JsonKey(name: "assetCode")
  String? assetCode;

  @JsonKey(name: "requestedLoanAmount")
  int? requestedLoanAmount;

  @JsonKey(name: "applicationId")
  String? applicationId;

  @JsonKey(name: "applicationStatus")
  String? applicationStatus;

  @JsonKey(name: "applicationState")
  String? applicationState;

  @JsonKey(name: "applicationCreatedOn")
  int? applicationCreatedOn;

  @JsonKey(name: "createdAt")
  int? createdAt;

  @JsonKey(name: "updatedAt")
  int? updatedAt;

  @JsonKey(name: "contractType")
  String? contractType;

  @JsonKey(name: "existingContractNo")
  String? existingContractNo;

  @JsonKey(name: "contractCode")
  String? contractCode;

  @JsonKey(name: "vertical")
  String? vertical;

  @JsonKey(name: "parentVertical")
  String? parentVertical;

  @JsonKey(name: "fiIndicator")
  bool? fiIndicator;

  @JsonKey(name: "pan")
  String? pan;

  @JsonKey(name: "leadSource")
  String? leadSource;

  @JsonKey(name: "leadSubSourceCode")
  String? leadSubSourceCode;

  @JsonKey(name: "branch")
  String? branch;

  @JsonKey(name: "assigned")
  bool? assigned;

  ApplicationsDetails(
      {this.leadId,
      this.firstName,
      this.middleName,
      this.lastName,
      this.mobileNumber,
      this.constitution,
      this.email,
      this.userid,
      this.applicantId,
      this.leadStatus,
      this.dealerCode,
      this.assetCode,
      this.requestedLoanAmount,
      this.applicationId,
      this.applicationStatus,
      this.applicationState,
      this.applicationCreatedOn,
      required this.createdAt,
      required this.updatedAt,
      required this.contractType,
      required this.existingContractNo,
      required this.contractCode,
      required this.vertical,
      this.fiIndicator,
      this.pan,
      this.leadSource,
      this.leadSubSourceCode,
      this.branch});

  factory ApplicationsDetails.fromJson(Map<String, dynamic> json) =>
      _$ApplicationsDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ApplicationsDetailsToJson(this);
}
