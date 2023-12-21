
import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";
import "lead_resp.dart";

part "execute_bre_resp.g.dart";


@JsonSerializable()
class ExecuteBreOfferResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final OfferDataList? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;


  ExecuteBreOfferResp(
      {required this.status,this.data, this.errorResponse});

  factory ExecuteBreOfferResp.fromJson(Map<String, dynamic> json) =>
      _$ExecuteBreOfferRespFromJson(json);

  Map<String, dynamic> toJson() => _$ExecuteBreOfferRespToJson(this);
}

@JsonSerializable()
class OfferDataList {
  @JsonKey(name: "offerList")
  final List<OfferData> offerList;

  OfferDataList({required this.offerList});

  factory OfferDataList.fromJson(Map<String, dynamic> json) => _$OfferDataListFromJson(json);

  Map<String, dynamic> toJson() => _$OfferDataListToJson(this);
}