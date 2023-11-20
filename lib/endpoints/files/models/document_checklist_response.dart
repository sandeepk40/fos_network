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
  @JsonKey(name: "name")
  late String name;

  @JsonKey(name: "extension")
  late String extension;

  @JsonKey(name: "content")
  late String content;

  @JsonKey(name: "docId")
  final String docId;

  @JsonKey(name: "docChecklistId")
  final String docChecklistId;

  @JsonKey(name: "docImageName")
  final String docImageName;

  @JsonKey(name: "category")
  late String? category;

  @JsonKey(name: "subCategory")
  late String? subCategory;

  @JsonKey(name: "isEligibleForDeferral")
  late bool? isEligibleForDeferral;

  GetUploadedDocumentsData(
      {required this.name,
      required this.extension,
      required this.content,
      required this.docChecklistId,
      required this.docId,
      required this.docImageName,
      this.category,
      this.subCategory,
      this.isEligibleForDeferral});

  factory GetUploadedDocumentsData.fromJson(Map<String, dynamic> json) =>
      _$GetUploadedDocumentsDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetUploadedDocumentsDataToJson(this);
}
