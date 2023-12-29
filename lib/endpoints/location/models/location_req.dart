import "package:json_annotation/json_annotation.dart";

part "location_req.g.dart";

@JsonSerializable()
class LocationReq {
  @JsonKey(name: "longitude")
  late double longitude;

  @JsonKey(name: "latitude")
  late double latitude;

  @JsonKey(name: "eventType")
  late String eventType;

  @JsonKey(name: "locationId")
  late int locationId;

  @JsonKey(name: "visitStatus")
  late String visitStatus;

  LocationReq(
      {required this.latitude,
      required this.longitude,
      required this.eventType,
      required this.locationId,
      required this.visitStatus});

  factory LocationReq.fromJson(Map<String, dynamic> json) =>
      _$LocationReqFromJson(json);

  Map<String, dynamic> toJson() => _$LocationReqToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocationReq &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          eventType == other.eventType &&
          locationId == other.locationId &&
          visitStatus == other.visitStatus;

  @override
  int get hashCode =>
      latitude.hashCode ^
      longitude.hashCode ^
      eventType.hashCode ^
      visitStatus.hashCode ^
      locationId.hashCode;
}
