import "package:json_annotation/json_annotation.dart";

part "document_meta_data_offer.g.dart";

@JsonSerializable()
class DocumentMetaDataOffer {
  @JsonKey(name: "leadId")
  String? leadId;
  @JsonKey(name: "applicationID")
  String? applicationID;
  @JsonKey(name: "ucicID")
  String? ucicID;

  DocumentMetaDataOffer({this.leadId, this.applicationID, this.ucicID});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentMetaDataOffer &&
          leadId == other.leadId &&
          ucicID == other.ucicID &&
          applicationID == other.applicationID;

  @override
  int get hashCode => leadId.hashCode ^ applicationID.hashCode;

  factory DocumentMetaDataOffer.fromJson(Map<String, dynamic> json) =>
      _$DocumentMetaDataOfferFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentMetaDataOfferToJson(this);
}
