import "package:json_annotation/json_annotation.dart";

part "deviations_and_conditions_req.g.dart";

@JsonSerializable(explicitToJson: true)
class DeviationsAndConditionsReq {
  @JsonKey(name: "deviationRequests")
  late List<DeviationsReq> deviationRequests;

  @JsonKey(name: "conditionRequests")
  late List<ConditionsReq> conditionRequests;

  DeviationsAndConditionsReq(
      {required this.deviationRequests, required this.conditionRequests});

  factory DeviationsAndConditionsReq.fromJson(Map<String, dynamic> json) =>
      _$DeviationsAndConditionsReqFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationsAndConditionsReqToJson(this);
}

@JsonSerializable()
class DeviationsReq {
  @JsonKey(name: "deviationPersona")
  late String deviationPersona;

  @JsonKey(name: "customerId")
  late String customerId;

  @JsonKey(name: "deviationCode")
  late List<String> deviationCode;

  @JsonKey(name: "remarks")
  late String remarks;

  @JsonKey(name: "docList")
  late List<String> docList;

  DeviationsReq(
      {required this.deviationCode,
      required this.remarks,
      required this.docList,
      required this.deviationPersona,
      required this.customerId});

  factory DeviationsReq.fromJson(Map<String, dynamic> json) =>
      _$DeviationsReqFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationsReqToJson(this);
}

@JsonSerializable()
class ConditionsReq {
  @JsonKey(name: "conditionKey")
  late String conditionKey;

  @JsonKey(name: "remarks")
  late String remarks;

  @JsonKey(name: "docList")
  late List<String> docList;

  @JsonKey(name: "isAddedToDeviation")
  late bool isAddedToDeviation;

  ConditionsReq(
      {required this.conditionKey,
      required this.remarks,
      required this.docList,
      required this.isAddedToDeviation});

  factory ConditionsReq.fromJson(Map<String, dynamic> json) =>
      _$ConditionsReqFromJson(json);

  Map<String, dynamic> toJson() => _$ConditionsReqToJson(this);
}
