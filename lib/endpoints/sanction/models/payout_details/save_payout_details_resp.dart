import "package:json_annotation/json_annotation.dart";

import "../../../common/error_response.dart";

part 'save_payout_details_resp.g.dart';
@JsonSerializable()
class SavePayoutiDetailsResp {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;
  SavePayoutiDetailsResp({required this.status,this.errorResponse});

  factory SavePayoutiDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$SavePayoutiDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$SavePayoutiDetailsRespToJson(this);
}
