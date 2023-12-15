import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part "deviations_resp.g.dart";

@JsonSerializable()
class DeviationResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  List<DeviationsData>? data;

  DeviationResp(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      this.data});

  factory DeviationResp.fromJson(Map<String, dynamic> json) =>
      _$DeviationRespFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationRespToJson(this);
}

@JsonSerializable()
class DeviationsData {
  @JsonKey(name: "count")
  late String count;

  @JsonKey(name: "ruleName")
  late String ruleName;

  @JsonKey(name: "deviationCode")
  late String deviationCode;

  @JsonKey(name: "remarks")
  late String remarks;

  @JsonKey(name: "approvalJustificationDocument")
  late String approvalJustificationDocument;

  DeviationsData(this.count, this.ruleName, this.deviationCode, this.remarks,
      this.approvalJustificationDocument);

  factory DeviationsData.fromJson(Map<String, dynamic> json) =>
      _$DeviationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationsDataToJson(this);
}
