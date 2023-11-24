import "package:json_annotation/json_annotation.dart";

part "document_meta_data.g.dart";

@JsonSerializable()
class DocumentMetaData {
  @JsonKey(name: "leadId")
  String? leadId;
  @JsonKey(name: "applicationID")
  String? applicationID;
  @JsonKey(name: "userId")
  String? userId;
  @JsonKey(name: "ucicID")
  String? ucicID;

  DocumentMetaData({this.leadId, this.applicationID, this.userId, this.ucicID});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentMetaData &&
          leadId == other.leadId &&
          ucicID == other.ucicID &&
          applicationID == other.applicationID &&
          userId == other.userId;

  @override
  int get hashCode =>
      leadId.hashCode ^ applicationID.hashCode ^ userId.hashCode;

  factory DocumentMetaData.fromJson(Map<String, dynamic> json) =>
      _$DocumentMetaDataFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentMetaDataToJson(this);
}
