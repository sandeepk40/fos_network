import "package:json_annotation/json_annotation.dart";
import "../../common/error_response.dart";

part "ckyc_document_resp.g.dart";

@JsonSerializable()
class CKYCDocumentsResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  CKYCDocumentData? data ;


  CKYCDocumentsResp({required this.status, required this.data});

  factory CKYCDocumentsResp.fromJson(Map<String, dynamic> json) =>
      _$CKYCDocumentsRespFromJson(json);

  Map<String, dynamic> toJson() => _$CKYCDocumentsRespToJson(this);
}

@JsonSerializable()
class CKYCDocumentData {
  @JsonKey(name: "name")
  String? name;

  @JsonKey(name: "extension")
  String? extension;

  @JsonKey(name: "content")
  String? content;

  @JsonKey(name: "docId")
  String? docId;

  @JsonKey(name: "docImageName")
  String? docImageName;

  @JsonKey(name: "docReferenceId")
  String? docReferenceId;


  CKYCDocumentData({
    required this.name,
    required this.content,
    required this.docId,
    required this.docImageName,
    required this.docReferenceId,
    required this.extension,

  });

  factory CKYCDocumentData.fromJson(Map<String, dynamic> json) =>
      _$CKYCDocumentDataFromJson(json);

  Map<String, dynamic> toJson() => _$CKYCDocumentDataToJson(this);
}

