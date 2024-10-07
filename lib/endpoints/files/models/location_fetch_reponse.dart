import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "location_fetch_reponse.g.dart";

@JsonSerializable()
class FetchLocationDistanceResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final FetchLocationDistanceLegs? data;

  FetchLocationDistanceResponse(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      this.data});

  factory FetchLocationDistanceResponse.fromJson(Map<String, dynamic> json) =>
      _$FetchLocationDistanceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FetchLocationDistanceResponseToJson(this);
}

@JsonSerializable()
class FetchLocationDistanceResponseData {
  @JsonKey(name: "routes")
  final List<FetchLocationDistanceRoutes> routes;

  FetchLocationDistanceResponseData({
    required this.routes,
  });

  factory FetchLocationDistanceResponseData.fromJson(
          Map<String, dynamic> json) =>
      _$FetchLocationDistanceResponseDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$FetchLocationDistanceResponseDataToJson(this);
}

@JsonSerializable()
class FetchLocationDistanceRoutes {
  @JsonKey(name: "legs")
  final List<FetchLocationDistanceLegs> legs;

  FetchLocationDistanceRoutes({
    required this.legs,
  });

  factory FetchLocationDistanceRoutes.fromJson(Map<String, dynamic> json) =>
      _$FetchLocationDistanceRoutesFromJson(json);

  Map<String, dynamic> toJson() => _$FetchLocationDistanceRoutesToJson(this);
}

@JsonSerializable()
class FetchLocationDistanceLegs {
  @JsonKey(name: "distance")
  final FetchLocationDistance distance;

  FetchLocationDistanceLegs({
    required this.distance,
  });

  factory FetchLocationDistanceLegs.fromJson(Map<String, dynamic> json) =>
      _$FetchLocationDistanceLegsFromJson(json);

  Map<String, dynamic> toJson() => _$FetchLocationDistanceLegsToJson(this);
}

@JsonSerializable()
class FetchLocationDistance {
  @JsonKey(name: "text")
  final String text;
  @JsonKey(name: "value")
  final String value;

  FetchLocationDistance({
    required this.text,
    required this.value,
  });

  factory FetchLocationDistance.fromJson(Map<String, dynamic> json) =>
      _$FetchLocationDistanceFromJson(json);

  Map<String, dynamic> toJson() => _$FetchLocationDistanceToJson(this);
}
