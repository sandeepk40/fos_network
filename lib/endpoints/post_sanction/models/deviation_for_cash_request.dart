import "package:json_annotation/json_annotation.dart";

part "deviation_for_cash_request.g.dart";


@JsonSerializable()
class DeviationForCashRequest {
  @JsonKey(name: "applicationId")
  String applicationId;
  @JsonKey(name: "customerId")
  String customerId;
  @JsonKey(name: "typeOfDeviation")
  String typeOfDeviation;
  @JsonKey(name: "approvingAuthorityLevel")
  String approvingAuthorityLevel;
  @JsonKey(name: "remarks",defaultValue: "")
  String? remarks;
  @JsonKey(name: "isDeviation")
  bool isDeviation;

  DeviationForCashRequest({
    required this.applicationId,
    required this.customerId,
    required this.typeOfDeviation,
    required this.approvingAuthorityLevel,
    required this.isDeviation,
    this.remarks,
  });

  factory DeviationForCashRequest.fromJson(Map<String, dynamic> json) => _$DeviationForCashRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationForCashRequestToJson(this);
}
