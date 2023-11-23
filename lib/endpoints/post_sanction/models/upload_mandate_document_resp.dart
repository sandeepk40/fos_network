import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "upload_mandate_document_resp.g.dart";

@JsonSerializable()
class UploadMandateDocumentResp {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  final UploadMandateDocumentData data;

  UploadMandateDocumentResp(
      {required this.status, this.errorResponse, required this.data});

  factory UploadMandateDocumentResp.fromJson(Map<String, dynamic> json) =>
      _$UploadMandateDocumentRespFromJson(json);

  Map<String, dynamic> toJson() => _$UploadMandateDocumentRespToJson(this);
}

@JsonSerializable()
class UploadMandateDocumentData {
  @JsonKey(name: "dmsIdentifier")
  late String dmsIdentifier;

  UploadMandateDocumentData({required this.dmsIdentifier});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UploadMandateDocumentData &&
          runtimeType == other.runtimeType &&
          dmsIdentifier == other.dmsIdentifier;

  @override
  int get hashCode => dmsIdentifier.hashCode;

  factory UploadMandateDocumentData.fromJson(Map<String, dynamic> json) =>
      _$UploadMandateDocumentDataFromJson(json);

  Map<String, dynamic> toJson() => _$UploadMandateDocumentDataToJson(this);
}
