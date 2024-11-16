import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "account_details_resp.g.dart";

@JsonSerializable()
class AccountDetailsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final AccountDetailsData? accountDetails;

  AccountDetailsResp(
      {required this.status, this.errorResponse, this.accountDetails});

  factory AccountDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$AccountDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDetailsRespToJson(this);
}

@JsonSerializable()
class AccountDetailsData {
  @JsonKey(name: "applicationId")
  late String applicationId;

  @JsonKey(name: "leadId")
  late String leadId;

  @JsonKey(name: "customerUUID")
  String customerUUID;

  AccountDetailsData({
    required this.applicationId,
    required this.leadId,
    required this.customerUUID,
  });

  factory AccountDetailsData.fromJson(Map<String, dynamic> json) =>
      _$AccountDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDetailsDataToJson(this);
}
