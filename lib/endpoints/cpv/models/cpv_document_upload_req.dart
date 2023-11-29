import "package:json_annotation/json_annotation.dart";

part "cpv_document_upload_req.g.dart";

@JsonSerializable()
class CPVDocumentUploadReq {
  @JsonKey(name: "cpvDocuments")
  final List<CpvDocuments> cpvDocuments;

  CPVDocumentUploadReq({
    required this.cpvDocuments,
  });

  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CPVDocumentUploadReq &&
          runtimeType == other.runtimeType &&
          cpvDocuments == other.cpvDocuments;

  @override
  int get hashCode => cpvDocuments.hashCode;

  factory CPVDocumentUploadReq.fromJson(Map<String, dynamic> json) =>
      _$CPVDocumentUploadReqFromJson(json);

  Map<String, dynamic> toJson() => _$CPVDocumentUploadReqToJson(this);
}

@JsonSerializable()
class CpvDocuments {
  @JsonKey(name: "documentType")
  late String documentType;

  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "image")
  late String image;

  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CpvDocuments &&
          runtimeType == other.runtimeType &&
          documentType == other.documentType &&
          name == other.name &&
          image == other.image;

  @override
  int get hashCode => documentType.hashCode ^ name.hashCode ^ image.hashCode;

  CpvDocuments(
      {required this.documentType, required this.name, required this.image});

  factory CpvDocuments.fromJson(Map<String, dynamic> json) =>
      _$CpvDocumentsFromJson(json);

  Map<String, dynamic> toJson() => _$CpvDocumentsToJson(this);
}
