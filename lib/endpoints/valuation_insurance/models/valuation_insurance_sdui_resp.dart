import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "../../leads/models/lead_resp.dart";

part "valuation_insurance_sdui_resp.g.dart";

@JsonSerializable()
class ValuationInsuranceSDUIResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  ResponseData data;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  late ErrorResponse? errorResponse;

  ValuationInsuranceSDUIResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory ValuationInsuranceSDUIResp.fromJson(Map<String, dynamic> json) =>
      _$ValuationInsuranceSDUIRespFromJson(json);

  Map<String, dynamic> toJson() => _$ValuationInsuranceSDUIRespToJson(this);
}

@JsonSerializable()
class ResponseData {
  @JsonKey(name: "title")
  late String? title;

  @JsonKey(name: "jsonKey")
  late String? jsonKey;

  @JsonKey(name: "fields")
  late List<LeadFields> fields;

  ResponseData(
      {required this.title, required this.jsonKey, required this.fields});

  factory ResponseData.fromJson(Map<String, dynamic> json) =>
      _$ResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseDataToJson(this);
}

