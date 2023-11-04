import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "leads_resp.g.dart";

@JsonSerializable()
class LeadsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late List<LeadInfo> leads;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LeadsResp(
      {required this.status,
      required this.leads,
      this.errorCode = "",
      this.errorResponse});

  factory LeadsResp.fromJson(Map<String, dynamic> json) =>
      _$LeadsRespFromJson(json);

  Map<String, dynamic> toJson() => _$LeadsRespToJson(this);
}

@JsonSerializable()
class LeadInfo {
  @JsonKey(name: "leadId")
  final String leadId;

  @JsonKey(name: "userId")
  final String userId;

  @JsonKey(name: "mobileNumber")
  final String mobileNumber;

  @JsonKey(name: "firstName")
  final String firstName;

  @JsonKey(name: "lastName")
  final String lastName;

  @JsonKey(name: "createdAt")
  final int createdAt;

  @JsonKey(name: "updatedAt")
  final int updatedAt;

  @JsonKey(name: "customerUUID")
  final String customerUUID;

  @JsonKey(name: "applicationId")
  final String applicationId;

  @JsonKey(name: "applicantId")
  final String applicantId;

  LeadInfo(
      {required this.leadId,
      required this.userId,
      required this.mobileNumber,
      required this.firstName,
      required this.lastName,
      required this.createdAt,
      required this.updatedAt,
      this.customerUUID = "",
      required this.applicantId,
      this.applicationId = ""});

  factory LeadInfo.fromJson(Map<String, dynamic> json) =>
      _$LeadInfoFromJson(json);

  Map<String, dynamic> toJson() => _$LeadInfoToJson(this);
}
