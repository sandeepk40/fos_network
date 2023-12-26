import "package:json_annotation/json_annotation.dart";

part "deviations_and_conditions_change_req.g.dart";

@JsonSerializable()
class DeviationsAndCondtionsChangeReq {
  @JsonKey(name: "changeRequest")
  late Map<String, dynamic> changeRequest;

  @JsonKey(name: "deviationRequests")
  late List<DeviationsReq> deviationRequests;

  @JsonKey(name: "conditionRequests")
  late List<ConditionsReq> conditionRequests;

  DeviationsAndCondtionsChangeReq(
      {required this.changeRequest,
      required this.deviationRequests,
      required this.conditionRequests});

  factory DeviationsAndCondtionsChangeReq.fromJson(Map<String, dynamic> json) =>
      _$DeviationsAndCondtionsChangeReqFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DeviationsAndCondtionsChangeReqToJson(this);
}

@JsonSerializable()
class DeviationsReq {
  @JsonKey(name: "deviationCode")
  late String deviationCode;

  @JsonKey(name: "remarks")
  late String remarks;

  @JsonKey(name: "docList")
  late List<String> docList;

  DeviationsReq(
      {required this.deviationCode,
      required this.remarks,
      required this.docList});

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
