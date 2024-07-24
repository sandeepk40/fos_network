import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import "../../common/error_response.dart";

part 'sanction_isdefferal_resp.g.dart';

SanctionIsDefferalPresentResp sanctionIsDefferalPresentRespFromJson(
        String str) =>
    SanctionIsDefferalPresentResp.fromJson(json.decode(str));

String sanctionIsDefferalPresentRespToJson(
        SanctionIsDefferalPresentResp data) =>
    json.encode(data.toJson());

@JsonSerializable()
class SanctionIsDefferalPresentResp {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "data")
  bool data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SanctionIsDefferalPresentResp({
    required this.status,
    required this.data,
    required this.errorResponse,
  });

  factory SanctionIsDefferalPresentResp.fromJson(Map<String, dynamic> json) =>
      _$SanctionIsDefferalPresentRespFromJson(json);

  Map<String, dynamic> toJson() => _$SanctionIsDefferalPresentRespToJson(this);
}
