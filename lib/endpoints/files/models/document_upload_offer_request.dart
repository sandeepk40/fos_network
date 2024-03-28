import "package:json_annotation/json_annotation.dart";

import "document_meta_data_offer.dart";

part "document_upload_offer_request.g.dart";

@JsonSerializable()
class DocumentUploadOfferRequest {
  @JsonKey(name: "document")
  late String document;
  @JsonKey(name: "key")
  late String key;
  @JsonKey(name: "docIdentifier")
  late String? docIdentifier;
  @JsonKey(name: "docRefId")
  late String? docRefId;
  @JsonKey(name: "docMetaData")
  late DocumentMetaDataOffer? docMetaData;

  DocumentUploadOfferRequest(
      {required this.document,
      required this.key,
      this.docIdentifier,
      this.docRefId,
      this.docMetaData});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentUploadOfferRequest &&
          runtimeType == other.runtimeType &&
          document == other.document &&
          docIdentifier == other.docIdentifier &&
          docRefId == other.docRefId &&
          key == other.key;

  @override
  int get hashCode => document.hashCode ^ key.hashCode;

  factory DocumentUploadOfferRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadOfferRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadOfferRequestToJson(this);
}
