import "package:json_annotation/json_annotation.dart";

part "no_offer_resp.g.dart";

@JsonSerializable()
class NoOfferResp {
  @JsonKey(name: "status")
  late String status;

  NoOfferResp({required this.status});

  factory NoOfferResp.fromJson(Map<String, dynamic> json) =>
      _$NoOfferRespFromJson(json);

  Map<String, dynamic> toJson() => _$NoOfferRespToJson(this);
}
