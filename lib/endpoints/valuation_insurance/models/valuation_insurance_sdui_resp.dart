import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "../../leads/models/lead_resp.dart";

part "valuation_insurance_sdui_resp.g.dart";

@JsonSerializable()
class ValuationInsuranceSDUIResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "fields")
  late List<LeadFields> fields;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ValuationInsuranceSDUIResp(
      {required this.status,
      required this.fields,
      this.errorCode = "",
      this.errorResponse});

  factory ValuationInsuranceSDUIResp.fromJson(Map<String, dynamic> json) =>
      _$ValuationInsuranceSDUIRespFromJson(json);

  Map<String, dynamic> toJson() => _$ValuationInsuranceSDUIRespToJson(this);
}
