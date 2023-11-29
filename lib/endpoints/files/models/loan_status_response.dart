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
  final LoanStatusResponseData data;

  LoanStatusResponse(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory LoanStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$LoanStatusResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoanStatusResponseToJson(this);
}

@JsonSerializable()
class LoanStatusResponseData {
  @JsonKey(name: "applicationStatus")
  final String applicationStatus;

  LoanStatusResponseData({required this.applicationStatus});

  factory LoanStatusResponseData.fromJson(Map<String, dynamic> json) =>
      _$LoanStatusResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$LoanStatusResponseDataToJson(this);
}
