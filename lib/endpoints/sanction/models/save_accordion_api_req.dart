import "package:json_annotation/json_annotation.dart";

part "save_accordion_api_req.g.dart";

@JsonSerializable()
class SaveAccordionCheckReq {
  @JsonKey(name: "applicationId")
  late String applicationId;

  @JsonKey(name: "customer")
  late Customer customer;

  SaveAccordionCheckReq({required this.applicationId, required this.customer});

  factory SaveAccordionCheckReq.fromJson(Map<String, dynamic> json) =>
      _$SaveAccordionCheckReqFromJson(json);

  Map<String, dynamic> toJson() => _$SaveAccordionCheckReqToJson(this);
}

@JsonSerializable()
class Customer {
  @JsonKey(name: "customerId")
  late String customerId;

  @JsonKey(name: "customerType")
  late String customerType;

  @JsonKey(name: "accordions")
  late List<Accordion> accordions;

  Customer({
    required this.customerId,
    required this.customerType,
    required this.accordions,
  });

  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerToJson(this);
}

@JsonSerializable()
class Accordion {
  @JsonKey(name: "jsonKey")
  late String jsonKey;

  @JsonKey(name: "completed")
  late bool completed;

  Accordion({
    required this.jsonKey,
    required this.completed,
  });

  factory Accordion.fromJson(Map<String, dynamic> json) =>
      _$AccordionFromJson(json);

  Map<String, dynamic> toJson() => _$AccordionToJson(this);
}
