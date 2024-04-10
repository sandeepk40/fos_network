import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "aml_match_resp.g.dart";

@JsonSerializable()
class AmlMatchResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  final AmlResultData amlResultData;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  AmlMatchResponse(
      {required this.status,
        required this.amlResultData,
        this.errorCode = "",
        this.errorResponse});

  factory AmlMatchResponse.fromJson(Map<String, dynamic> json) =>
      _$AmlMatchResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AmlMatchResponseToJson(this);
}

@JsonSerializable()
class AmlResultData {
  @JsonKey(name: "amlResult")
  final List<AmlResult> amlResults;

  AmlResultData({required this.amlResults});

  factory AmlResultData.fromJson(Map<String, dynamic> json) =>
      _$AmlResultDataFromJson(json);

  Map<String, dynamic> toJson() => _$AmlResultDataToJson(this);
}

@JsonSerializable()
class AmlResult {
  @JsonKey(name: "customerId")
  String? customerId;

  @JsonKey(name: "customerType")
  String? customerType;

  @JsonKey(name: "match")
  bool? match;

  AmlResult(
  {this.customerId, this.customerType, this.match});

  Map<String, dynamic> toJson() => _$AmlResultToJson(this);

  factory AmlResult.fromJson(Map<String, dynamic> json) =>
      _$AmlResultFromJson(json);
}