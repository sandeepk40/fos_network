import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "soa_analysis_response.g.dart";

@JsonSerializable()
class SOAAnalysisResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SOAAnalysisResponse({
    required this.status,
    this.errorResponse,
  });

  factory SOAAnalysisResponse.fromJson(Map<String, dynamic> json) =>
      _$SOAAnalysisResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SOAAnalysisResponseToJson(this);
}
