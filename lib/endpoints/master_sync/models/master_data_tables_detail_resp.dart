import "package:json_annotation/json_annotation.dart";
part "master_data_tables_detail_resp.g.dart";

@JsonSerializable()
class MasterDataTablesDetailResp {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "data")
  List<MasterDataTablesDetail>? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  MasterDataTablesDetailResp(
      {required this.status, required this.data, required this.errorResponse});

  factory MasterDataTablesDetailResp.fromJson(Map<String, dynamic> json) =>
      _$MasterDataTablesDetailRespFromJson(json);

  Map<String, dynamic> toJson() => _$MasterDataTablesDetailRespToJson(this);
}

@JsonSerializable()
class MasterDataTablesDetail {
  @JsonKey(name: "id")
  String id;
  @JsonKey(name: "jobName")
  String? jobName;
  @JsonKey(name: "jobVersion")
  int? jobVersion;
  @JsonKey(name: "s3url")
  String? s3Url;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "error")
  String? error;
  @JsonKey(name: "active")
  bool? active;
  @JsonKey(name: "createdAt")
  DateTime? createdAt;
  @JsonKey(name: "updatedAt")
  DateTime? updatedAt;

  MasterDataTablesDetail({
    required this.id,
    this.jobName,
    this.jobVersion,
    this.s3Url,
    this.description,
    this.error,
    this.active,
    this.createdAt,
    this.updatedAt,
  });

  factory MasterDataTablesDetail.fromJson(Map<String, dynamic> json) =>
      _$MasterDataTablesDetailFromJson(json);

  Map<String, dynamic> toJson() => _$MasterDataTablesDetailToJson(this);
}

@JsonSerializable()
class ErrorResponse {
  @JsonKey(name: "code")
  String? code;
  @JsonKey(name: "messages")
  List<String>? messages;

  ErrorResponse({
    this.code,
    this.messages,
  });

  factory ErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorResponseToJson(this);
}
