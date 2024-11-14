import "package:json_annotation/json_annotation.dart";

part "reset_accordion_check_req_model.g.dart";

@JsonSerializable()
class ResetAccordionCheckReqModel {
  @JsonKey(name: "applicationNumber")
  final String applicationNumber;

  @JsonKey(name: "customerState")
  final String customerState;

  @JsonKey(name: "applicationState")
  final String applicationState;

  ResetAccordionCheckReqModel({
    required this.applicationNumber,
    required this.customerState,
    required this.applicationState,
  });

  factory ResetAccordionCheckReqModel.fromJson(Map<String, dynamic> json) =>
      _$ResetAccordionCheckReqModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResetAccordionCheckReqModelToJson(this);
}
