import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "document_checklist_response.g.dart";

@JsonSerializable()
class DocumentCheckListResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final List<GetUploadedDocumentsData> data;

  DocumentCheckListResponse(
      {required this.status,
      this.errorCode = "",
      this.errorResponse,
      required this.data});

  factory DocumentCheckListResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentCheckListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentCheckListResponseToJson(this);
}

@JsonSerializable()
class GetUploadedDocumentsData {
  @JsonKey(name: "content")
  late String? content;

  @JsonKey(name: "docReferenceId")
  final String docReferenceId;

  @JsonKey(name: "docImageName")
  final String? docImageName;

  @JsonKey(name: "extension")
  final String? extension;

  @JsonKey(name: "docId")
  final String? documentId;

  @JsonKey(name: "dmsId")
  final String? dmsId;

  @JsonKey(name: "gcpId")
  final String? gcpId;
  
  @JsonKey(name: "isCPCSendBack")
  final bool? isCPCSendBack;

  @JsonKey(name: "isManualSign")
  final bool? isManualSign;

  @JsonKey(name: "isDigitallyVerified")
  final bool? isDigitallyVerified;

  GetUploadedDocumentsData(
      {required this.docReferenceId,
    required this.documentId,
    this.dmsId,
    this.gcpId,
      this.docImageName,
      this.extension,
      this.isCPCSendBack,
      this.isManualSign,
    this.isDigitallyVerified,
  });

  factory GetUploadedDocumentsData.fromJson(Map<String, dynamic> json) =>
      _$GetUploadedDocumentsDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetUploadedDocumentsDataToJson(this);
}
