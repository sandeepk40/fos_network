import "package:json_annotation/json_annotation.dart";

import "../../common/error_response.dart";

part "document_upload_proceed_response.g.dart";

@JsonSerializable()
class DocumentUploadProceedResponse {
  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  DocumentUploadProceedData? data;

  DocumentUploadProceedResponse(
      {required this.status,
        required this.data,
        this.errorCode = "",
        this.errorResponse});

  factory DocumentUploadProceedResponse.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadProceedResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadProceedResponseToJson(this);
}

@JsonSerializable()
class DocumentUploadProceedData {
  @JsonKey(name: "isDeferralsDeviationsPresent")
  bool? isDeferralsDeviationsPresent;

  @JsonKey(name: "deferralsDeviationsPresent")
  bool? deferralsDeviationsPresent;

  DocumentUploadProceedData(
      {this.isDeferralsDeviationsPresent, this.deferralsDeviationsPresent});

  factory DocumentUploadProceedData.fromJson(Map<String, dynamic> json) =>
      _$DocumentUploadProceedDataFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentUploadProceedDataToJson(this);
}
