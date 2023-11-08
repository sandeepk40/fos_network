import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "document_upload_response.g.dart";

@JsonSerializable()
class DocumentUploadResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late Data? data;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  DocumentUploadResponse({required this.status, this.data, this.errorResponse});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentUploadResponse &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          data == other.data &&
          errorResponse == other.errorResponse;

  @override
  int get hashCode => data.hashCode ^ status.hashCode ^ errorResponse.hashCode;

  factory DocumentUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadResponseToJson(this);
}

/**
 * Can be edited as sealed class once dart is updated to version 3
 **/
@JsonSerializable()
class Data {
  @JsonKey(name: "documentId")
  late String documentId;

  @JsonKey(name: "key")
  late String key;

  @JsonKey(name: "docIdentifier")
  late String? docIdentifier;

  Data({required this.documentId, required this.key, this.docIdentifier});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Data &&
          runtimeType == other.runtimeType &&
          documentId == other.documentId &&
          docIdentifier == other.docIdentifier &&
          key == other.key;

  @override
  int get hashCode => key.hashCode ^ documentId.hashCode;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
