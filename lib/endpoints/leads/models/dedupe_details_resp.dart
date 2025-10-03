
import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "../../sanction/models/probable_match/probable_match_response.dart";

part "dedupe_details_resp.g.dart";

/// Represents an eligibility message object
@JsonSerializable()
class EligibilityMessage {
  @JsonKey(name: "apiName")
  final String apiName;

  @JsonKey(name: "data")
  final String message;

  EligibilityMessage({
    required this.apiName,
    required this.message,
  });

  factory EligibilityMessage.fromJson(Map<String, dynamic> json) =>
      _$EligibilityMessageFromJson(json);

  Map<String, dynamic> toJson() => _$EligibilityMessageToJson(this);
}

/// Custom converter to handle either List<ProbableMatch> or EligibilityMessage
class DedupeDataConverter implements JsonConverter<Object?, dynamic> {
  const DedupeDataConverter();

  @override
  Object? fromJson(dynamic json) {
    if (json is List) {
      return json
          .map((e) => ProbableMatch.fromJson(e as Map<String, dynamic>))
          .toList();
    } else if (json is Map<String, dynamic> && json.containsKey("apiName")) {
      return EligibilityMessage.fromJson(json);
    }
    return null;
  }

  @override
  dynamic toJson(Object? object) {
    if (object is List<ProbableMatch>) {
      return object.map((e) => e.toJson()).toList();
    } else if (object is EligibilityMessage) {
      return object.toJson();
    }
    return null;
  }
}

/// ✅ Unified model using the custom converter
@JsonSerializable()
class DedupeDetailsRespV2 {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "data")
  @DedupeDataConverter()
  final Object? data;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  DedupeDetailsRespV2({
    required this.status,
    this.data,
    this.errorResponse,
  });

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
