import "package:json_annotation/json_annotation.dart";

part "save_accordion_api_req.g.dart";

@JsonSerializable(explicitToJson: true)
class SaveAccordionCheckReq {

  @JsonKey(name: "customer")
  late List<Customer> customer;

  SaveAccordionCheckReq({required this.customer});

  factory SaveAccordionCheckReq.fromJson(Map<String, dynamic> json) =>
      _$SaveAccordionCheckReqFromJson(json);

  Map<String, dynamic> toJson() => _$SaveAccordionCheckReqToJson(this);
}

@JsonSerializable(explicitToJson: true)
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

  @JsonKey(name: "accordionCompleted")
  late bool accordionCompleted;

  Accordion({
    required this.jsonKey,
    required this.accordionCompleted,
  });

  factory Accordion.fromJson(Map<String, dynamic> json) =>
      _$AccordionFromJson(json);

  Map<String, dynamic> toJson() => _$AccordionToJson(this);
}
