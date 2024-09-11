import "package:json_annotation/json_annotation.dart";
part "cashFlow_options.g.dart";

@JsonSerializable()
class CashFlowOptions {
  @JsonKey(name: "key")
  final dynamic key;
  @JsonKey(name: "value")
  final String value;
  CashFlowOptions({required this.key, required this.value});
  factory CashFlowOptions.fromJson(Map<String, dynamic> json) =>
      _$CashFlowOptionsFromJson(json);
  Map<String, dynamic> toJson() => _$CashFlowOptionsToJson(this);
}
