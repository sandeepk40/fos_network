import "package:json_annotation/json_annotation.dart";

import "document_meta_data_customer.dart";

part "document_upload_customer_request.g.dart";

@JsonSerializable()
class DocumentUploadCustomerRequest {
  @JsonKey(name: "document")
  late String document;
  @JsonKey(name: "key")
  late String key;
  @JsonKey(name: "docIdentifier")
  late String? docIdentifier;
  @JsonKey(name: "docRefId")
  late String? docRefId;
  @JsonKey(name: "docMetaData")
  late DocumentMetaDataCustomer? docMetaData;

  DocumentUploadCustomerRequest(
      {required this.document,
      required this.key,
      this.docIdentifier,
      this.docRefId,
      this.docMetaData});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentUploadCustomerRequest &&
          runtimeType == other.runtimeType &&
          document == other.document &&
          docIdentifier == other.docIdentifier &&
          docRefId == other.docRefId &&
          key == other.key;

  @override
  int get hashCode => document.hashCode ^ key.hashCode;

  factory DocumentUploadCustomerRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadCustomerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadCustomerRequestToJson(this);
}
