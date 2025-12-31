import "package:json_annotation/json_annotation.dart";

part "dmsdocumentresponse.g.dart";

@JsonSerializable()
class DmsDocumentResponse {
  DmsDocumentResponse({
    required this.ngoGetDocumentBdoResponse,
  });

  @JsonKey(name: 'NGOGetDocumentBDOResponse')
  final NgoGetDocumentBdoResponse? ngoGetDocumentBdoResponse;
  static const String ngoGetDocumentBdoResponseKey =
      "NGOGetDocumentBDOResponse";

  factory DmsDocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$DmsDocumentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DmsDocumentResponseToJson(this);
}

@JsonSerializable()
class NgoGetDocumentBdoResponse {
  NgoGetDocumentBdoResponse({
    required this.createdByAppName,
    required this.docContent,
    required this.documentName,
    required this.documentSize,
    required this.documentType,
    required this.message,
    required this.statusCode,
  });

  final String? createdByAppName;
  static const String createdByAppNameKey = "createdByAppName";

  final String? docContent;
  static const String docContentKey = "docContent";

  final String? documentName;
  static const String documentNameKey = "documentName";

  final String? documentSize;
  static const String documentSizeKey = "documentSize";

  final String? documentType;
  static const String documentTypeKey = "documentType";

  final String? message;
  static const String messageKey = "message";

  final String? statusCode;
  static const String statusCodeKey = "statusCode";

  factory NgoGetDocumentBdoResponse.fromJson(Map<String, dynamic> json) =>
      _$NgoGetDocumentBdoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$NgoGetDocumentBdoResponseToJson(this);
}
