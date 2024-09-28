import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "../../sanction/models/probable_match/probable_match_response.dart";

part "save_dde_response.g.dart";

@JsonSerializable()
class SaveDDEResponse {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final DedupeDetailRespData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SaveDDEResponse({this.data, required this.status, this.errorResponse});

  factory SaveDDEResponse.fromJson(Map<String, dynamic> json) =>
      _$SaveDDEResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SaveDDEResponseToJson(this);
}
