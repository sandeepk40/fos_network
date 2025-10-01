import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "pcl_resp.g.dart";

@JsonSerializable()
class PCLResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late List<ClosureResponse>? data;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  PCLResp(
      {required this.status,
      required this.data,
      this.errorCode = "",
      this.errorResponse});

  factory PCLResp.fromJson(Map<String, dynamic> json) =>
      _$PCLRespFromJson(json);

  Map<String, dynamic> toJson() => _$PCLRespToJson(this);
}

@JsonSerializable()
class ClosureResponse {
  @JsonKey(name: "responseMessage")
  final String? responseMessage;

  @JsonKey(name: "accountType")
  final String accountType;

  @JsonKey(name: "closureAmount")
  final String closureAmount;

  @JsonKey(name: "chargeTypes")
  final List<ChargeType> chargeTypes;

  ClosureResponse({
    this.responseMessage,
    required this.accountType,
    required this.closureAmount,
    required this.chargeTypes,
  });

  factory ClosureResponse.fromJson(Map<String, dynamic> json) =>
      _$ClosureResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ClosureResponseToJson(this);
}

@JsonSerializable()
class ChargeType {
  @JsonKey(name: "chargeDescription")
  final String chargeDescription;

  @JsonKey(name: "chargeAmount")
  final String chargeAmount;

  ChargeType({
    required this.chargeDescription,
    required this.chargeAmount,
  });

  factory ChargeType.fromJson(Map<String, dynamic> json) =>
      _$ChargeTypeFromJson(json);

  Map<String, dynamic> toJson() => _$ChargeTypeToJson(this);
}
