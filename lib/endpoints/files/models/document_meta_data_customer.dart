import "package:json_annotation/json_annotation.dart";

part "document_meta_data_customer.g.dart";

@JsonSerializable()
class DocumentMetaDataCustomer {
  @JsonKey(name: "leadId")
  String? leadId;
  @JsonKey(name: "applicationID")
  String? applicationID;
  @JsonKey(name: "customerId")
  String? customerId;

  DocumentMetaDataCustomer({this.leadId, this.applicationID, this.customerId});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentMetaDataCustomer &&
          leadId == other.leadId &&
          customerId == other.customerId &&
          applicationID == other.applicationID;

  @override
  int get hashCode => leadId.hashCode ^ applicationID.hashCode;

  factory DocumentMetaDataCustomer.fromJson(Map<String, dynamic> json) =>
      _$DocumentMetaDataCustomerFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentMetaDataCustomerToJson(this);
}
