import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "reset_accordion_check_res_model.g.dart";

@JsonSerializable()
class ResetAccordionCheckResModel {
  @JsonKey(name: "status")
  final String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ResetAccordionCheckResModel({required this.status, this.errorResponse});

  factory ResetAccordionCheckResModel.fromJson(Map<String, dynamic> json) =>
      _$ResetAccordionCheckResModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResetAccordionCheckResModelToJson(this);
}
