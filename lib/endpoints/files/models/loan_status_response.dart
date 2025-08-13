import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "loan_status_response.g.dart";

@JsonSerializable()
class LoanStatusResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final LoanStatusResponseData? data;

  LoanStatusResponse(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      this.data});

  factory LoanStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$LoanStatusResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoanStatusResponseToJson(this);
}

@JsonSerializable()
class LoanStatusResponseData {
  @JsonKey(name: "applicationStatus")
  final String applicationStatus;

  @JsonKey(name: "applicationStage")
  final String? applicationStage;

  @JsonKey(name: "customerStatusResponse")
  final List<CustomerStatus> customerStatus;

  LoanStatusResponseData({
    required this.applicationStatus,
    this.applicationStage,
    required this.customerStatus,
  });

  factory LoanStatusResponseData.fromJson(Map<String, dynamic> json) =>
      _$LoanStatusResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$LoanStatusResponseDataToJson(this);
}

@JsonSerializable()
class CustomerStatus {
  @JsonKey(name: "customerId")
  late final String customerId;

  @JsonKey(name: "customerStatus")
  late final String customerStatus;

  CustomerStatus({
    required this.customerId,
    required this.customerStatus,
  });

  factory CustomerStatus.fromJson(Map<String, dynamic> json) =>
      _$CustomerStatusFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerStatusToJson(this);
}
