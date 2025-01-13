import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "deferrals_deviations_resp.g.dart";

@JsonSerializable()
class DeferralsDeviationsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final DeferralsDeviationsData? data;

  DeferralsDeviationsResp(
      {required this.status, this.errorResponse, this.data});

  factory DeferralsDeviationsResp.fromJson(Map<String, dynamic> json) =>
      _$DeferralsDeviationsRespFromJson(json);

  Map<String, dynamic> toJson() => _$DeferralsDeviationsRespToJson(this);
}

@JsonSerializable()
class DeferralsDeviationsData {
  @JsonKey(name: "personas")
  final List<Personas>? personas;

  DeferralsDeviationsData({this.personas});

  factory DeferralsDeviationsData.fromJson(Map<String, dynamic> json) =>
      _$DeferralsDeviationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$DeferralsDeviationsDataToJson(this);
}

@JsonSerializable()
class Personas {
  @JsonKey(name: "persona")
  final String? persona;

  @JsonKey(name: "name")
  final String? name;

  @JsonKey(name: "deviations")
  final List<DeviationsDeferredDocumentsDetails>? deviations;

  @JsonKey(name: "deferrals")
  final List<DeviationsDeferredDocumentsDetails>? deferrals;

  Personas({this.persona, this.name, this.deviations, this.deferrals});

  factory Personas.fromJson(Map<String, dynamic> json) =>
      _$PersonasFromJson(json);

  Map<String, dynamic> toJson() => _$PersonasToJson(this);
}

@JsonSerializable()
class DeviationsDeferredDocumentsDetails {
  @JsonKey(name: "deferralTillDate")
  final String? deferralTillDate;

  @JsonKey(name: "description")
  final String? description;

  @JsonKey(name: "approval")
  final String? approval;

  @JsonKey(name: "deviationCode")
  final String? deviationCode;

  @JsonKey(name: "docName")
  final String? docName;
  DeviationsDeferredDocumentsDetails({
    this.deferralTillDate,
    this.description,
    this.approval,
    this.deviationCode,
    this.docName
  });

  factory DeviationsDeferredDocumentsDetails.fromJson(
          Map<String, dynamic> json) =>
      _$DeviationsDeferredDocumentsDetailsFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DeviationsDeferredDocumentsDetailsToJson(this);
}
