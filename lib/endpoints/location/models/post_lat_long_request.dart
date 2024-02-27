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

  @JsonKey(name: "locationId")
  late int locationId;

  @JsonKey(name: "visitStatus")
  late String visitStatus;

  @JsonKey(name: "lastLogout", defaultValue: 0)
  late int? lastLogout;

  PostLatLongRequest(
      {required this.lat,
      required this.long,
      required this.eventType,
      required this.locationId,
      required this.visitStatus});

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
          locationId == other.locationId &&
          visitStatus == other.visitStatus;

  @override
  int get hashCode =>
      lat.hashCode ^
      long.hashCode ^
      eventType.hashCode ^
      visitStatus.hashCode ^
      locationId.hashCode;
}
