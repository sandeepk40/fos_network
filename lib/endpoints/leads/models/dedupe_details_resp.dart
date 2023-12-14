import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "../../sanction/models/probable_match/probable_match_response.dart";

part "dedupe_details_resp.g.dart";

@JsonSerializable()
class DedupeDetailsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final ProbableMatch? data;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DedupeDetailsResp(
      {this.data,
      required this.status,
      this.errorCode = "",
      this.errorResponse});

  factory DedupeDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$DedupeDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$DedupeDetailsRespToJson(this);
}
