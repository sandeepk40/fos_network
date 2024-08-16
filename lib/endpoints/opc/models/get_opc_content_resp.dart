import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "get_opc_content_resp.g.dart";

@JsonSerializable()
class GetOPCContentResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late OPCContentData data;

  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  GetOPCContentResp(
      {required this.status, this.errorResponse, required this.data});

  factory GetOPCContentResp.fromJson(Map<String, dynamic> json) =>
      _$GetOPCContentRespFromJson(json);

  Map<String, dynamic> toJson() => _$GetOPCContentRespToJson(this);
}

@JsonSerializable()
class OPCContentData {
  @JsonKey(name: "content")
  late String content;

  @JsonKey(name: "version")
  late String version;

  OPCContentData({required this.content, required this.version});

  factory OPCContentData.fromJson(Map<String, dynamic> json) =>
      _$OPCContentDataFromJson(json);

  Map<String, dynamic> toJson() => _$OPCContentDataToJson(this);
}
