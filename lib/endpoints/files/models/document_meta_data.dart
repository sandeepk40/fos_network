import "package:json_annotation/json_annotation.dart";

part "document_meta_data.g.dart";

@JsonSerializable()
class DocumentMetaData {
  @JsonKey(name: "leadId")
  String? leadId;
  @JsonKey(name: "applicationId")
  String? applicationId;
  @JsonKey(name: "userId")
  String? userId;

  DocumentMetaData({this.leadId, this.applicationId, this.userId});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentMetaData &&
          leadId == other.leadId &&
          applicationId == other.applicationId &&
          userId == other.userId;

  @override
  int get hashCode =>
      leadId.hashCode ^ applicationId.hashCode ^ userId.hashCode;

  factory DocumentMetaData.fromJson(Map<String, dynamic> json) =>
      _$DocumentMetaDataFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentMetaDataToJson(this);
}
