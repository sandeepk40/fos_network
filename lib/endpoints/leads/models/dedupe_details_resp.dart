import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "../../sanction/models/probable_match/probable_match_response.dart";

part "dedupe_details_resp.g.dart";

@JsonSerializable()
class DedupeDetailsRespV2 {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final List<ProbableMatch>? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DedupeDetailsRespV2({this.data, required this.status, this.errorResponse});

  factory DedupeDetailsRespV2.fromJson(Map<String, dynamic> json) =>
      _$DedupeDetailsRespV2FromJson(json);

  Map<String, dynamic> toJson() => _$DedupeDetailsRespV2ToJson(this);
}

@JsonSerializable()
class DedupeDetailsRespV1 {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final ProbableMatch? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DedupeDetailsRespV1({this.data, required this.status, this.errorResponse});

  factory DedupeDetailsRespV1.fromJson(Map<String, dynamic> json) =>
      _$DedupeDetailsRespV1FromJson(json);

  Map<String, dynamic> toJson() => _$DedupeDetailsRespV1ToJson(this);
}

@JsonSerializable()
class DedupeDetailsResp {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  final DedupeDetailRespData? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DedupeDetailsResp({this.data, required this.status, this.errorResponse});

  factory DedupeDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$DedupeDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$DedupeDetailsRespToJson(this);
}
