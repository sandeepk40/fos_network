import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part 'total_exposure_cad_limit_resp.g.dart';

@JsonSerializable()
class TotalExposureCadLimitResponse {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "data")
  CadLimitData? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  TotalExposureCadLimitResponse({
    this.status,
    this.data,
    this.errorResponse,
  });

  factory TotalExposureCadLimitResponse.fromJson(Map<String, dynamic> json) =>
      _$TotalExposureCadLimitResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TotalExposureCadLimitResponseToJson(this);
}

@JsonSerializable()
class CadLimitData {
  @JsonKey(name: "approvingAuthorityLevel")
  String? approvingAuthorityLevel;
  @JsonKey(name: "cadLimitDataList")
  List<CadLimitDataList>? cadLimitDataList;

  CadLimitData({
    this.approvingAuthorityLevel,
    this.cadLimitDataList,
  });

  factory CadLimitData.fromJson(Map<String, dynamic> json) =>
      _$CadLimitDataFromJson(json);

  Map<String, dynamic> toJson() => _$CadLimitDataToJson(this);
}

@JsonSerializable()
class CadLimitDataList {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "value")
  String? value;

  CadLimitDataList({
    this.title,
    this.value,
  });

  factory CadLimitDataList.fromJson(Map<String, dynamic> json) =>
      _$CadLimitDataListFromJson(json);

  Map<String, dynamic> toJson() => _$CadLimitDataListToJson(this);
}
