import "package:json_annotation/json_annotation.dart";

part "no_offer_data.g.dart";

@JsonSerializable()
class NoOfferData {
  @JsonKey(name: "uniqueId")
  String? uniqueId;

  @JsonKey(name: "personaDocuments")
  List<PersonaDocuments> personaDocList = [];

  NoOfferData({this.uniqueId, this.personaDocList = const []});

  Map<String, dynamic> toJson() => _$NoOfferDataToJson(this);

  factory NoOfferData.fromJson(Map<String, dynamic> json) =>
      _$NoOfferDataFromJson(json);
}

@JsonSerializable()
class PersonaDocuments {
  @JsonKey(name: "uniqueId")
  String? uniqueId;

  @JsonKey(name: "maxAvailAmount")
  String? maxAvailAmount;

  @JsonKey(name: "name")
  String? name;

  @JsonKey(name: "customerType")
  String? customerType;

  @JsonKey(name: "customerId")
  String? customerId;

  @JsonKey(name: "noOfferDocList")
  List<NoOfferDocument> noOfferDocList = [];

  PersonaDocuments(
      {this.uniqueId,
      this.maxAvailAmount,
      this.name,
      this.customerType,
      this.customerId,
      this.noOfferDocList = const []});

  Map<String, dynamic> toJson() => _$PersonaDocumentsToJson(this);

  factory PersonaDocuments.fromJson(Map<String, dynamic> json) =>
      _$PersonaDocumentsFromJson(json);
}

@JsonSerializable()
class NoOfferDocument {
  @JsonKey(name: "refId")
  String? refId;

  @JsonKey(name: "docName")
  String? docName;

  @JsonKey(name: "period")
  String? period;

  @JsonKey(name: "status")
  String? status;

  @JsonKey(name: "isMandatory")
  bool? isMandatory;
  ///TODO:Sushmita-need to recheck key before raising PR
  @JsonKey(name: "isChoice")
  bool? isChoice;

  @JsonKey(name: "isConditionalMandatory")
  bool? isConditionalMandatory;

  NoOfferDocument(
      {this.refId,
      this.docName,
      this.period,
      this.status,
      this.isMandatory,
      this.isChoice,
      this.isConditionalMandatory});

  Map<String, dynamic> toJson() => _$NoOfferDocumentToJson(this);

  factory NoOfferDocument.fromJson(Map<String, dynamic> json) =>
      _$NoOfferDocumentFromJson(json);
}
