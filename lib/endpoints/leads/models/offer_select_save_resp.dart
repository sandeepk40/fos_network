import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "offer_select_save_resp.g.dart";

@JsonSerializable()
class OfferSelectSaveResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  OfferSelectSaveResp(this.status, this.errorResponse);

  factory OfferSelectSaveResp.fromJson(Map<String, dynamic> json) =>
      _$OfferSelectSaveRespFromJson(json);

  Map<String, dynamic> toJson(OfferSelectSaveResp offerSelectResp) =>
      _$OfferSelectSaveRespToJson(offerSelectResp);
}
