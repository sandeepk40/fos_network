import "package:json_annotation/json_annotation.dart";

part "no_offer_req.g.dart";

@JsonSerializable()
class NoOfferReq {
  @JsonKey(name: "applicationNumber")
  late String applicationNumber;

  NoOfferReq({
    required this.applicationNumber,
  });

  factory NoOfferReq.fromJson(Map<String, dynamic> json) =>
      _$NoOfferReqFromJson(json);

  Map<String, dynamic> toJson() => _$NoOfferReqToJson(this);
}
