import "package:json_annotation/json_annotation.dart";

part "broker_model.g.dart";

@JsonSerializable()
class BrokerModel {
  @JsonKey(name: "entityCode")
  late String entityCode;

  @JsonKey(name: "name")
  late String name;

  BrokerModel({
    required this.entityCode,
    required this.name,
  });

  factory BrokerModel.fromJson(Map<String, dynamic> json) =>
      _$BrokerModelFromJson(json);

  Map<String, dynamic> toJson() => _$BrokerModelToJson(this);
}
