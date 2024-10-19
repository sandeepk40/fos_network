import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "submit_valuation_insurance_resp.g.dart";

@JsonSerializable()
class SubmitValuationInsuranceResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late String? data;

  SubmitValuationInsuranceResp(
      {required this.status, this.errorResponse, required this.data});

  factory SubmitValuationInsuranceResp.fromJson(Map<String, dynamic> json) =>
      _$SubmitValuationInsuranceRespFromJson(json);

  Map<String, dynamic> toJson() => _$SubmitValuationInsuranceRespToJson(this);
}
