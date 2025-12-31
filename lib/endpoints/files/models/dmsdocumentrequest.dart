import "package:json_annotation/json_annotation.dart";

part "dmsdocumentrequest.g.dart";

@JsonSerializable()
class DmsDocumentRequest {
  DmsDocumentRequest({
    required this.ngoGetDocumentBdo,
  });

  @JsonKey(name: 'NGOGetDocumentBDO')
  final NgoGetDocumentBdo? ngoGetDocumentBdo;
  static const String ngoGetDocumentBdoKey = "NGOGetDocumentBDO";

  factory DmsDocumentRequest.fromJson(Map<String, dynamic> json) =>
      _$DmsDocumentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DmsDocumentRequestToJson(this);
}

@JsonSerializable()
class NgoGetDocumentBdo {
  NgoGetDocumentBdo({
    required this.cabinetName,
    required this.docIndex,
    required this.siteId,
    required this.volumeId,
    required this.passAlgoType,
  });

  final String? cabinetName;
  static const String cabinetNameKey = "cabinetName";

  final String? docIndex;
  static const String docIndexKey = "docIndex";

  final String? siteId;
  static const String siteIdKey = "siteId";

  final String? volumeId;
  static const String volumeIdKey = "volumeId";

  final String? passAlgoType;
  static const String passAlgoTypeKey = "passAlgoType";

  factory NgoGetDocumentBdo.fromJson(Map<String, dynamic> json) =>
      _$NgoGetDocumentBdoFromJson(json);

  Map<String, dynamic> toJson() => _$NgoGetDocumentBdoToJson(this);
}
