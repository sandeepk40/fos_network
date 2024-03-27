import "package:json_annotation/json_annotation.dart";

part "document_meta_data.g.dart";

@JsonSerializable()
class DocumentMetaData {
  @JsonKey(name: "leadId")
  String? leadId;
  @JsonKey(name: "applicationID")
  String? applicationID;
  @JsonKey(name: "customerId")
  String? customerId;

  DocumentMetaData({this.leadId, this.applicationID, this.customerId});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentMetaData &&
          leadId == other.leadId &&
          customerId == other.customerId &&
          applicationID == other.applicationID;

  @override
  int get hashCode => leadId.hashCode ^ applicationID.hashCode;

  factory DocumentMetaData.fromJson(Map<String, dynamic> json) =>
      _$DocumentMetaDataFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentMetaDataToJson(this);
}
