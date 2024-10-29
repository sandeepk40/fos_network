import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "triangulation_resp.g.dart";

@JsonSerializable()
class TriangulationResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final TriangulationResult triangulationResultData;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  TriangulationResponse(
      {required this.status,
      required this.triangulationResultData,
      this.errorCode = "",
      this.errorResponse});

  factory TriangulationResponse.fromJson(Map<String, dynamic> json) =>
      _$TriangulationResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TriangulationResponseToJson(this);
}



@JsonSerializable()
class TriangulationResult {
  @JsonKey(name: "bureauStatus")
  String? bureauStatus;

  @JsonKey(name: "hunterStatus")
  String? hunterStatus;


  TriangulationResult({this.bureauStatus, this.hunterStatus});

  Map<String, dynamic> toJson() => _$TriangulationResultToJson(this);

  factory TriangulationResult.fromJson(Map<String, dynamic> json) =>
      _$TriangulationResultFromJson(json);
}
