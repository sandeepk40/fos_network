import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "no_offer_resp.g.dart";

@JsonSerializable()
class NoOfferResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  NoOfferResp({required this.status, this.errorResponse});

  factory NoOfferResp.fromJson(Map<String, dynamic> json) =>
      _$NoOfferRespFromJson(json);

  Map<String, dynamic> toJson() => _$NoOfferRespToJson(this);
}
