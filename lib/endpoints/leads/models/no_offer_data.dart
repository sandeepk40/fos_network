import "package:json_annotation/json_annotation.dart";

part "no_offer_data.g.dart";

@JsonSerializable()
class NoOfferData {
  @JsonKey(name: "maxAvailAmount")
  String? maxAvailAmount;

  @JsonKey(name: "noOfferDocList")
  List<NoOfferDocument> noOfferDocList = [];

  NoOfferData({this.maxAvailAmount, this.noOfferDocList = const []});

  Map<String, dynamic> toJson() => _$NoOfferDataToJson(this);

  factory NoOfferData.fromJson(Map<String, dynamic> json) =>
      _$NoOfferDataFromJson(json);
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

  @JsonKey(name: "name")
  String? name;

  @JsonKey(name: "customerId")
  String? customerId;

  @JsonKey(name: "customerType")
  String? customerType;
  NoOfferDocument(
      this.refId, this.docName, this.period, this.status, this.isMandatory,this.name,this.customerId,this.customerType);

  Map<String, dynamic> toJson() => _$NoOfferDocumentToJson(this);

  factory NoOfferDocument.fromJson(Map<String, dynamic> json) =>
      _$NoOfferDocumentFromJson(json);
}
