import "package:json_annotation/json_annotation.dart";

part "sanction_offer_proceed_api_req.g.dart";

@JsonSerializable()
class OfferSelectReq {
  @JsonKey(name: "applicationNumber")
  late String applicationNumber;

  @JsonKey(name: "offerId")
  late String offerId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is OfferSelectReq &&
              runtimeType == other.runtimeType &&
              applicationNumber == other.applicationNumber &&
              offerId == other.offerId;

  @override
  int get hashCode =>
      applicationNumber.hashCode ^
      offerId.hashCode;

  OfferSelectReq(
      {required this.applicationNumber,
        required this.offerId,
      });

  factory OfferSelectReq.fromJson(Map<String, dynamic> json) =>
      _$OfferSelectReqFromJson(json);

  Map<String, dynamic> toJson() => _$OfferSelectReqToJson(this);
}
