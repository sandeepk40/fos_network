import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "mandatory_docs_upload_status_res.g.dart";

@JsonSerializable()
class MandatoryDocsUploadStatusRes {
    @JsonKey(name: "status")
    final String status;

    @JsonKey(name: "errorResponse")
    final ErrorResponse? errorResponse;

    @JsonKey(name: "data")
    final List<DocumentsUploadedStatus>? data;

    MandatoryDocsUploadStatusRes(
    {required this.status, this.errorResponse, this.data});

    factory MandatoryDocsUploadStatusRes.fromJson(Map<String, dynamic> json) =>
    _$MandatoryDocsUploadStatusResFromJson(json);

    Map<String, dynamic> toJson() => _$MandatoryDocsUploadStatusResToJson(this);
}


@JsonSerializable()
class DocumentsUploadedStatus {
    @JsonKey(name: "customerId")
    late String? customerId;

    @JsonKey(name: "isAllMandatoryUploaded")
    late bool? isAllMandatoryUploaded;

  @JsonKey(name: "missingMandatoryDocs")
  late List<String>? missingMandatoryDocs;
  
  @JsonKey(name: "isFTUEarnPayDCO")
  late bool? isFTUEarnPayDCO;

  DocumentsUploadedStatus({
    this.customerId,
    this.isAllMandatoryUploaded,
    this.missingMandatoryDocs,
    this.isFTUEarnPayDCO,
  });

    factory DocumentsUploadedStatus.fromJson(Map<String, dynamic> json) =>
        _$DocumentsUploadedStatusFromJson(json);

    Map<String, dynamic> toJson() => _$DocumentsUploadedStatusToJson(this);
}