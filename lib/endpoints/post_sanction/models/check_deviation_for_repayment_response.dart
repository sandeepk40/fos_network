import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "check_deviation_for_repayment_response.g.dart";



@JsonSerializable()
class CheckDeviationForRepaymentResponse {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "data")
  CheckDeviationForRepaymentData? data;
  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  CheckDeviationForRepaymentResponse(
      {required this.status, this.data, this.errorResponse});

  factory CheckDeviationForRepaymentResponse.fromJson(
          Map<String, dynamic> json) =>
      _$CheckDeviationForRepaymentResponseFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CheckDeviationForRepaymentResponseToJson(this);
}

@JsonSerializable()
class CheckDeviationForRepaymentData {
  @JsonKey(name: "isDeviationRequired")
  bool isDeviationRequired;
  @JsonKey(name: "deviationMessage", defaultValue: "")
  String deviationMessage;
  @JsonKey(name: "deviationType", defaultValue: "")
  String deviationType;
  @JsonKey(name: "deviationCode", defaultValue: "")
  String deviationCode;
  @JsonKey(name: "deviationAuthorityLevel", defaultValue: "")
  String deviationAuthorityLevel;

  CheckDeviationForRepaymentData({
    required this.isDeviationRequired,
    required this.deviationMessage,
    required this.deviationType,
    required this.deviationCode,
    required this.deviationAuthorityLevel,
  });

  factory CheckDeviationForRepaymentData.fromJson(Map<String, dynamic> json) =>
      _$CheckDeviationForRepaymentDataFromJson(json);

  Map<String, dynamic> toJson() => _$CheckDeviationForRepaymentDataToJson(this);
}
