import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "deviation_for_cash_response.g.dart";

@JsonSerializable()
class DeviationForCashResponse {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "errorResponse")
  final ErrorResponse? errorResponse;

  DeviationForCashResponse({
    required this.status,
     this.errorResponse,
  });

  factory DeviationForCashResponse.fromJson(Map<String, dynamic> json) => _$DeviationForCashResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DeviationForCashResponseToJson(this);
}
