import "package:json_annotation/json_annotation.dart";

part "post_lat_long_request.g.dart";

@JsonSerializable()
class PostLatLongRequest {
  @JsonKey(name: "longitude")
  late double long;

  @JsonKey(name: "latitude")
  late double lat;

  @JsonKey(name: "eventType")
  late String eventType;

  @JsonKey(name: "eventTime")
  late String eventTime;

  PostLatLongRequest({
    required this.lat,
    required this.long,
    required this.eventType,
    required this.eventTime,
  });

  factory PostLatLongRequest.fromJson(Map<String, dynamic> json) =>
      _$PostLatLongRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostLatLongRequestToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostLatLongRequest &&
          runtimeType == other.runtimeType &&
          lat == other.lat &&
          long == other.long &&
          eventType == other.eventType &&
          eventTime == other.eventTime;

  @override
  int get hashCode =>
      lat.hashCode ^ long.hashCode ^ eventType.hashCode ^ eventTime.hashCode;
}
